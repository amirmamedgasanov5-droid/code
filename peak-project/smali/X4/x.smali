.class public final LX4/x;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LX4/M;

.field public final synthetic O:LX4/e;

.field public final synthetic P:LX4/P;

.field public final synthetic Q:Ljava/lang/Float;


# direct methods
.method public constructor <init>(LX4/M;LX4/e;LX4/P;Ljava/lang/Float;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX4/x;->N:LX4/M;

    iput-object p2, p0, LX4/x;->O:LX4/e;

    iput-object p3, p0, LX4/x;->P:LX4/P;

    iput-object p4, p0, LX4/x;->Q:Ljava/lang/Float;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 6

    new-instance p2, LX4/x;

    iget-object v3, p0, LX4/x;->P:LX4/P;

    iget-object v4, p0, LX4/x;->Q:Ljava/lang/Float;

    iget-object v1, p0, LX4/x;->N:LX4/M;

    iget-object v2, p0, LX4/x;->O:LX4/e;

    move-object v0, p2

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LX4/x;-><init>(LX4/M;LX4/e;LX4/P;Ljava/lang/Float;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LX4/x;->M:I

    sget-object v3, Lx4/n;->a:Lx4/n;

    iget-object v4, v0, LX4/x;->O:LX4/e;

    iget-object v5, v0, LX4/x;->P:LX4/P;

    const/4 v6, 0x2

    const/4 v7, 0x4

    const/4 v8, 0x3

    const/4 v9, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v9, :cond_2

    if-eq v2, v6, :cond_1

    if-eq v2, v8, :cond_2

    if-ne v2, v7, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    :goto_0
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_3
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    sget-object v2, LX4/I;->a:LX4/J;

    iget-object v10, v0, LX4/x;->N:LX4/M;

    if-ne v10, v2, :cond_4

    iput v9, v0, LX4/x;->M:I

    invoke-interface {v4, v5, v0}, LX4/e;->c(LX4/f;LB4/d;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_9

    return-object v1

    :cond_4
    sget-object v2, LX4/I;->b:LX4/J;

    const/4 v9, 0x0

    if-ne v10, v2, :cond_6

    invoke-virtual {v5}, LY/H;->h()LY4/x;

    move-result-object v2

    new-instance v7, LX4/v;

    invoke-direct {v7, v6, v9}, LD4/j;-><init>(ILB4/d;)V

    iput v6, v0, LX4/x;->M:I

    invoke-static {v2, v7, v0}, LX4/F;->g(LX4/e;LK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_5

    return-object v1

    :cond_5
    :goto_1
    iput v8, v0, LX4/x;->M:I

    invoke-interface {v4, v5, v0}, LX4/e;->c(LX4/f;LB4/d;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_9

    return-object v1

    :cond_6
    invoke-virtual {v5}, LY/H;->h()LY4/x;

    move-result-object v12

    new-instance v11, LX4/K;

    invoke-direct {v11, v10, v9}, LX4/K;-><init>(LX4/M;LB4/d;)V

    sget v2, LX4/q;->a:I

    new-instance v2, LY4/m;

    sget-object v8, LB4/j;->I:LB4/j;

    sget-object v15, LW4/a;->I:LW4/a;

    const/4 v14, -0x2

    move-object v10, v2

    move-object v13, v8

    move-object/from16 p1, v15

    invoke-direct/range {v10 .. v15}, LY4/m;-><init>(LK4/f;LX4/e;LB4/i;ILW4/a;)V

    new-instance v10, LX4/L;

    invoke-direct {v10, v6, v9}, LD4/j;-><init>(ILB4/d;)V

    new-instance v6, LX4/n;

    invoke-direct {v6, v2, v10}, LX4/n;-><init>(LY4/m;LX4/L;)V

    invoke-static {v6}, LX4/F;->e(LX4/e;)LX4/e;

    move-result-object v2

    invoke-static {v2}, LX4/F;->e(LX4/e;)LX4/e;

    move-result-object v15

    new-instance v2, LX4/w;

    iget-object v6, v0, LX4/x;->Q:Ljava/lang/Float;

    invoke-direct {v2, v4, v5, v6, v9}, LX4/w;-><init>(LX4/e;LX4/P;Ljava/lang/Float;LB4/d;)V

    iput v7, v0, LX4/x;->M:I

    new-instance v14, LX4/p;

    invoke-direct {v14, v2, v9}, LX4/p;-><init>(LX4/w;LB4/d;)V

    new-instance v2, LY4/m;

    const/16 v17, -0x2

    move-object v13, v2

    move-object/from16 v16, v8

    move-object/from16 v18, p1

    invoke-direct/range {v13 .. v18}, LY4/m;-><init>(LK4/f;LX4/e;LB4/i;ILW4/a;)V

    const/4 v4, 0x0

    move-object/from16 v5, p1

    invoke-interface {v2, v8, v4, v5}, LY4/o;->a(LB4/i;ILW4/a;)LX4/e;

    move-result-object v2

    sget-object v4, LY4/q;->I:LY4/q;

    invoke-interface {v2, v4, v0}, LX4/e;->c(LX4/f;LB4/d;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_7

    goto :goto_2

    :cond_7
    move-object v2, v3

    :goto_2
    if-ne v2, v1, :cond_8

    goto :goto_3

    :cond_8
    move-object v2, v3

    :goto_3
    if-ne v2, v1, :cond_9

    return-object v1

    :cond_9
    :goto_4
    return-object v3
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX4/x;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX4/x;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX4/x;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
