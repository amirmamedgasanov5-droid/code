.class public final Lf0/v;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Lf0/T;

.field public final synthetic J:Lr1/N;

.field public final synthetic K:I

.field public final synthetic L:I

.field public final synthetic M:Lf0/s0;

.field public final synthetic N:Lw1/u;

.field public final synthetic O:LD/c;

.field public final synthetic P:LH0/q;

.field public final synthetic Q:LH0/q;

.field public final synthetic R:LH0/q;

.field public final synthetic S:LH0/q;

.field public final synthetic T:Lc0/b;

.field public final synthetic U:Lq0/Z;

.field public final synthetic V:Z

.field public final synthetic W:Z

.field public final synthetic X:LK4/c;

.field public final synthetic Y:LV1/g;

.field public final synthetic Z:LD1/c;


# direct methods
.method public constructor <init>(Lf0/T;Lr1/N;IILf0/s0;Lw1/u;LD/c;LH0/q;LH0/q;LH0/q;LH0/q;Lc0/b;Lq0/Z;ZZLK4/c;LV1/g;LD1/c;)V
    .locals 2

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    iput-object v1, v0, Lf0/v;->I:Lf0/T;

    move-object v1, p2

    iput-object v1, v0, Lf0/v;->J:Lr1/N;

    move v1, p3

    iput v1, v0, Lf0/v;->K:I

    move v1, p4

    iput v1, v0, Lf0/v;->L:I

    move-object v1, p5

    iput-object v1, v0, Lf0/v;->M:Lf0/s0;

    move-object v1, p6

    iput-object v1, v0, Lf0/v;->N:Lw1/u;

    move-object v1, p7

    iput-object v1, v0, Lf0/v;->O:LD/c;

    move-object v1, p8

    iput-object v1, v0, Lf0/v;->P:LH0/q;

    move-object v1, p9

    iput-object v1, v0, Lf0/v;->Q:LH0/q;

    move-object v1, p10

    iput-object v1, v0, Lf0/v;->R:LH0/q;

    move-object v1, p11

    iput-object v1, v0, Lf0/v;->S:LH0/q;

    move-object v1, p12

    iput-object v1, v0, Lf0/v;->T:Lc0/b;

    move-object v1, p13

    iput-object v1, v0, Lf0/v;->U:Lq0/Z;

    move/from16 v1, p14

    iput-boolean v1, v0, Lf0/v;->V:Z

    move/from16 v1, p15

    iput-boolean v1, v0, Lf0/v;->W:Z

    move-object/from16 v1, p16

    iput-object v1, v0, Lf0/v;->X:LK4/c;

    move-object/from16 v1, p17

    iput-object v1, v0, Lf0/v;->Y:LV1/g;

    move-object/from16 v1, p18

    iput-object v1, v0, Lf0/v;->Z:LD1/c;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    check-cast v2, Lv0/r;

    move-object/from16 v3, p2

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    and-int/lit8 v4, v3, 0x3

    const/4 v5, 0x1

    const/4 v6, 0x2

    if-eq v4, v6, :cond_0

    move v4, v5

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    and-int/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_7

    sget-object v3, LH0/n;->a:LH0/n;

    iget-object v9, v0, Lf0/v;->I:Lf0/T;

    iget-object v4, v9, Lf0/T;->g:Lv0/g0;

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LD1/f;

    iget v4, v4, LD1/f;->I:F

    const/4 v7, 0x0

    invoke-static {v4, v7, v6, v3}, Landroidx/compose/foundation/layout/c;->g(FFILH0/q;)LH0/q;

    move-result-object v3

    new-instance v4, Lf0/H;

    iget v6, v0, Lf0/v;->K:I

    iget v7, v0, Lf0/v;->L:I

    iget-object v8, v0, Lf0/v;->J:Lr1/N;

    invoke-direct {v4, v6, v7, v8}, Lf0/H;-><init>(IILr1/N;)V

    invoke-static {v3, v4}, LH0/a;->b(LH0/q;LK4/f;)LH0/q;

    move-result-object v3

    invoke-virtual {v2, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {v2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v4, :cond_1

    sget-object v4, Lv0/n;->a:Lv0/U;

    if-ne v6, v4, :cond_2

    :cond_1
    new-instance v6, LA2/e;

    const/16 v4, 0x15

    invoke-direct {v6, v4, v9}, LA2/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v2, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2
    check-cast v6, LK4/a;

    iget-object v4, v0, Lf0/v;->M:Lf0/s0;

    iget-object v7, v4, Lf0/s0;->f:Lv0/g0;

    invoke-virtual {v7}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LV/v0;

    iget-object v13, v0, Lf0/v;->N:Lw1/u;

    sget v10, Lr1/M;->c:I

    iget-wide v10, v13, Lw1/u;->b:J

    const/16 v12, 0x20

    shr-long v14, v10, v12

    long-to-int v14, v14

    move-object/from16 p1, v2

    iget-wide v1, v4, Lf0/s0;->e:J

    move-object/from16 v16, v6

    shr-long v5, v1, v12

    long-to-int v5, v5

    if-eq v14, v5, :cond_3

    goto :goto_1

    :cond_3
    const-wide v5, 0xffffffffL

    and-long v14, v10, v5

    long-to-int v14, v14

    and-long/2addr v1, v5

    long-to-int v1, v1

    if-eq v14, v1, :cond_4

    goto :goto_1

    :cond_4
    invoke-static {v10, v11}, Lr1/M;->f(J)I

    move-result v14

    :goto_1
    iput-wide v10, v4, Lf0/s0;->e:J

    iget-object v1, v13, Lw1/u;->a:Lr1/g;

    iget-object v2, v0, Lf0/v;->O:LD/c;

    invoke-static {v2, v1}, Lf0/O;->l(LD/c;Lr1/g;)Lw1/C;

    move-result-object v1

    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    if-eqz v2, :cond_6

    const/4 v5, 0x1

    if-ne v2, v5, :cond_5

    new-instance v2, Lf0/I;

    move-object/from16 v6, v16

    invoke-direct {v2, v4, v14, v1, v6}, Lf0/I;-><init>(Lf0/s0;ILw1/C;LK4/a;)V

    goto :goto_2

    :cond_5
    new-instance v1, LD2/c;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1

    :cond_6
    move-object/from16 v6, v16

    new-instance v2, Lf0/x0;

    invoke-direct {v2, v4, v14, v1, v6}, Lf0/x0;-><init>(Lf0/s0;ILw1/C;LK4/a;)V

    :goto_2
    invoke-static {v3}, LO3/N2;->b(LH0/q;)LH0/q;

    move-result-object v1

    invoke-interface {v1, v2}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    iget-object v2, v0, Lf0/v;->P:LH0/q;

    invoke-interface {v1, v2}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    iget-object v2, v0, Lf0/v;->Q:LH0/q;

    invoke-interface {v1, v2}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    new-instance v2, Lf0/u0;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v8}, Lf0/u0;-><init>(ILjava/lang/Object;)V

    invoke-static {v1, v2}, LH0/a;->b(LH0/q;LK4/f;)LH0/q;

    move-result-object v1

    iget-object v2, v0, Lf0/v;->R:LH0/q;

    invoke-interface {v1, v2}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    iget-object v2, v0, Lf0/v;->S:LH0/q;

    invoke-interface {v1, v2}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    iget-object v2, v0, Lf0/v;->T:Lc0/b;

    invoke-static {v1, v2}, Landroidx/compose/foundation/relocation/a;->a(LH0/q;Lc0/b;)LH0/q;

    move-result-object v1

    new-instance v2, Lf0/u;

    iget-object v8, v0, Lf0/v;->U:Lq0/Z;

    iget-object v15, v0, Lf0/v;->Z:LD1/c;

    iget v3, v0, Lf0/v;->L:I

    iget-boolean v10, v0, Lf0/v;->V:Z

    iget-boolean v11, v0, Lf0/v;->W:Z

    iget-object v12, v0, Lf0/v;->X:LK4/c;

    iget-object v14, v0, Lf0/v;->Y:LV1/g;

    move-object v7, v2

    move/from16 v16, v3

    invoke-direct/range {v7 .. v16}, Lf0/u;-><init>(Lq0/Z;Lf0/T;ZZLK4/c;Lw1/u;LV1/g;LD1/c;I)V

    const v3, 0x54340ce8

    move-object/from16 v4, p1

    invoke-static {v3, v2, v4}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v2

    const/16 v3, 0x30

    invoke-static {v1, v2, v4, v3}, LP3/p0;->a(LH0/q;LD0/g;Lv0/r;I)V

    goto :goto_3

    :cond_7
    move-object v4, v2

    invoke-virtual {v4}, Lv0/r;->U()V

    :goto_3
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
