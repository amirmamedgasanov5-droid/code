.class public final LM2/k0;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:La1/r;

.field public L:I

.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:LU4/w;

.field public final synthetic P:LR/c;

.field public final synthetic Q:LM2/c0;


# direct methods
.method public constructor <init>(LU4/w;LR/c;LM2/c0;LB4/d;)V
    .locals 0

    iput-object p1, p0, LM2/k0;->O:LU4/w;

    iput-object p2, p0, LM2/k0;->P:LR/c;

    iput-object p3, p0, LM2/k0;->Q:LM2/c0;

    invoke-direct {p0, p4}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 4

    new-instance v0, LM2/k0;

    iget-object v1, p0, LM2/k0;->P:LR/c;

    iget-object v2, p0, LM2/k0;->Q:LM2/c0;

    iget-object v3, p0, LM2/k0;->O:LU4/w;

    invoke-direct {v0, v3, v1, v2, p1}, LM2/k0;-><init>(LU4/w;LR/c;LM2/c0;LB4/d;)V

    iput-object p2, v0, LM2/k0;->N:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    iget-object v1, v0, LM2/k0;->N:Ljava/lang/Object;

    check-cast v1, La1/F;

    sget-object v2, LC4/a;->I:LC4/a;

    iget v3, v0, LM2/k0;->M:I

    iget-object v4, v0, LM2/k0;->O:LU4/w;

    sget-object v5, La1/k;->I:La1/k;

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x2

    if-eqz v3, :cond_2

    if-eq v3, v6, :cond_1

    if-ne v3, v9, :cond_0

    iget v3, v0, LM2/k0;->L:I

    iget-object v8, v0, LM2/k0;->K:La1/r;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v10, p1

    goto :goto_1

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v3, p1

    goto :goto_0

    :cond_2
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput-object v1, v0, LM2/k0;->N:Ljava/lang/Object;

    iput v6, v0, LM2/k0;->M:I

    invoke-static {v1, v8, v5, v0}, LV/x1;->b(La1/F;ZLa1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_3

    return-object v2

    :cond_3
    :goto_0
    check-cast v3, La1/r;

    sget-object v10, LU4/x;->L:LU4/x;

    new-instance v11, LM2/i0;

    iget-object v12, v0, LM2/k0;->P:LR/c;

    invoke-direct {v11, v12, v7}, LM2/i0;-><init>(LR/c;LB4/d;)V

    invoke-static {v4, v7, v10, v11, v6}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move/from16 v16, v8

    move-object v8, v3

    move/from16 v3, v16

    :cond_4
    iput-object v1, v0, LM2/k0;->N:Ljava/lang/Object;

    iput-object v8, v0, LM2/k0;->K:La1/r;

    iput v3, v0, LM2/k0;->L:I

    iput v9, v0, LM2/k0;->M:I

    invoke-virtual {v1, v5, v0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v2, :cond_5

    return-object v2

    :cond_5
    :goto_1
    check-cast v10, La1/j;

    iget-object v10, v10, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_6
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, La1/r;

    iget-wide v12, v12, La1/r;->a:J

    iget-wide v14, v8, La1/r;->a:J

    invoke-static {v12, v13, v14, v15}, La1/q;->e(JJ)Z

    move-result v12

    if-eqz v12, :cond_6

    goto :goto_2

    :cond_7
    move-object v11, v7

    :goto_2
    check-cast v11, La1/r;

    if-nez v11, :cond_8

    goto :goto_3

    :cond_8
    iget-wide v12, v11, La1/r;->c:J

    const-wide v14, 0xffffffffL

    and-long/2addr v12, v14

    long-to-int v10, v12

    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    iget-wide v12, v8, La1/r;->c:J

    and-long/2addr v12, v14

    long-to-int v12, v12

    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    sub-float/2addr v10, v12

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    invoke-virtual {v1}, La1/F;->M()Lh1/O0;

    move-result-object v12

    invoke-interface {v12}, Lh1/O0;->a()F

    move-result v12

    cmpl-float v10, v10, v12

    if-lez v10, :cond_9

    move v3, v6

    :cond_9
    iget-boolean v10, v11, La1/r;->d:Z

    if-nez v10, :cond_4

    if-nez v3, :cond_a

    new-instance v1, LM2/j0;

    iget-object v2, v0, LM2/k0;->Q:LM2/c0;

    invoke-direct {v1, v2, v7}, LM2/j0;-><init>(LM2/c0;LB4/d;)V

    const/4 v2, 0x3

    invoke-static {v4, v7, v7, v1, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_a
    :goto_3
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LM2/k0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LM2/k0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LM2/k0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
