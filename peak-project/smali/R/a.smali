.class public final LR/a;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public M:LR/m;

.field public N:Lkotlin/jvm/internal/q;

.field public O:I

.field public final synthetic P:LR/c;

.field public final synthetic Q:Ljava/lang/Object;

.field public final synthetic R:LR/h;

.field public final synthetic S:J

.field public final synthetic T:LK4/c;


# direct methods
.method public constructor <init>(LR/c;Ljava/lang/Object;LR/h;JLK4/c;LB4/d;)V
    .locals 0

    iput-object p1, p0, LR/a;->P:LR/c;

    iput-object p2, p0, LR/a;->Q:Ljava/lang/Object;

    iput-object p3, p0, LR/a;->R:LR/h;

    iput-wide p4, p0, LR/a;->S:J

    iput-object p6, p0, LR/a;->T:LK4/c;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p7}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 24

    move-object/from16 v7, p0

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, v7, LR/a;->O:I

    const/4 v2, 0x1

    iget-object v14, v7, LR/a;->P:LR/c;

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, v7, LR/a;->N:Lkotlin/jvm/internal/q;

    iget-object v1, v7, LR/a;->M:LR/m;

    :try_start_0
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    goto/16 :goto_2

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    :try_start_1
    iget-object v1, v14, LR/c;->c:LR/m;

    iget-object v3, v14, LR/c;->a:LR/E0;

    iget-object v3, v3, LR/E0;->a:LK4/c;

    iget-object v4, v7, LR/a;->Q:Ljava/lang/Object;

    invoke-interface {v3, v4}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LR/r;

    iput-object v3, v1, LR/m;->K:LR/r;
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_0

    iget-object v3, v7, LR/a;->R:LR/h;

    :try_start_2
    invoke-interface {v3}, LR/h;->f()Ljava/lang/Object;

    move-result-object v1

    iget-object v4, v14, LR/c;->e:Lv0/g0;

    invoke-virtual {v4, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v4, v14, LR/c;->d:Lv0/g0;

    invoke-virtual {v4, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v1, v14, LR/c;->c:LR/m;

    iget-object v4, v1, LR/m;->J:Lv0/g0;

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v17

    iget-object v4, v1, LR/m;->K:LR/r;

    invoke-static {v4}, LR/d;->g(LR/r;)LR/r;

    move-result-object v18

    iget-wide v4, v1, LR/m;->L:J

    iget-boolean v6, v1, LR/m;->N:Z

    new-instance v13, LR/m;

    iget-object v1, v1, LR/m;->I:LR/E0;

    const-wide/high16 v21, -0x8000000000000000L

    move-object v15, v13

    move-object/from16 v16, v1

    move-wide/from16 v19, v4

    move/from16 v23, v6

    invoke-direct/range {v15 .. v23}, LR/m;-><init>(LR/E0;Ljava/lang/Object;LR/r;JJZ)V

    new-instance v15, Lkotlin/jvm/internal/q;

    invoke-direct {v15}, Ljava/lang/Object;-><init>()V

    iget-wide v4, v7, LR/a;->S:J

    iget-object v11, v7, LR/a;->T:LK4/c;

    new-instance v6, LI2/k;

    const/4 v1, 0x1

    move-object v8, v6

    move-object v9, v14

    move-object v10, v13

    move-object v12, v15

    move-object v2, v13

    move v13, v1

    invoke-direct/range {v8 .. v13}, LI2/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iput-object v2, v7, LR/a;->M:LR/m;

    iput-object v15, v7, LR/a;->N:Lkotlin/jvm/internal/q;

    const/4 v1, 0x1

    iput v1, v7, LR/a;->O:I

    move-object v1, v2

    move-object v8, v2

    move-object v2, v3

    move-wide v3, v4

    move-object v5, v6

    move-object/from16 v6, p0

    invoke-static/range {v1 .. v6}, LR/d;->c(LR/m;LR/h;JLK4/c;LD4/c;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_2

    return-object v0

    :cond_2
    move-object v1, v8

    move-object v0, v15

    :goto_0
    iget-boolean v0, v0, Lkotlin/jvm/internal/q;->I:Z

    if-eqz v0, :cond_3

    sget-object v0, LR/i;->I:LR/i;

    goto :goto_1

    :cond_3
    sget-object v0, LR/i;->J:LR/i;

    :goto_1
    invoke-static {v14}, LR/c;->a(LR/c;)V

    new-instance v2, LR/j;

    invoke-direct {v2, v1, v0}, LR/j;-><init>(LR/m;LR/i;)V
    :try_end_2
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_2} :catch_0

    return-object v2

    :goto_2
    invoke-static {v14}, LR/c;->a(LR/c;)V

    throw v0
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    move-object v7, p1

    check-cast v7, LB4/d;

    new-instance p1, LR/a;

    iget-wide v4, p0, LR/a;->S:J

    iget-object v6, p0, LR/a;->T:LK4/c;

    iget-object v1, p0, LR/a;->P:LR/c;

    iget-object v2, p0, LR/a;->Q:Ljava/lang/Object;

    iget-object v3, p0, LR/a;->R:LR/h;

    move-object v0, p1

    invoke-direct/range {v0 .. v7}, LR/a;-><init>(LR/c;Ljava/lang/Object;LR/h;JLK4/c;LB4/d;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, v0}, LR/a;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
