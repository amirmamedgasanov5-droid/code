.class public abstract LR/d;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LR/n;

.field public static final b:LR/o;

.field public static final c:LR/p;

.field public static final d:LR/q;

.field public static final e:LR/n;

.field public static final f:LR/o;

.field public static final g:LR/p;

.field public static final h:LR/q;

.field public static final i:[F

.field public static final j:LR/E0;

.field public static final k:LR/E0;

.field public static final l:LR/E0;

.field public static final m:LR/E0;

.field public static final n:LR/E0;

.field public static final o:LR/E0;

.field public static final p:LR/E0;

.field public static final q:LR/E0;

.field public static final r:LR/E0;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 3

    new-instance v0, LR/n;

    const/high16 v1, 0x7f800000    # Float.POSITIVE_INFINITY

    invoke-direct {v0, v1}, LR/n;-><init>(F)V

    sput-object v0, LR/d;->a:LR/n;

    new-instance v0, LR/o;

    invoke-direct {v0, v1, v1}, LR/o;-><init>(FF)V

    sput-object v0, LR/d;->b:LR/o;

    new-instance v0, LR/p;

    invoke-direct {v0, v1, v1, v1}, LR/p;-><init>(FFF)V

    sput-object v0, LR/d;->c:LR/p;

    new-instance v0, LR/q;

    invoke-direct {v0, v1, v1, v1, v1}, LR/q;-><init>(FFFF)V

    sput-object v0, LR/d;->d:LR/q;

    new-instance v0, LR/n;

    const/high16 v1, -0x800000    # Float.NEGATIVE_INFINITY

    invoke-direct {v0, v1}, LR/n;-><init>(F)V

    sput-object v0, LR/d;->e:LR/n;

    new-instance v0, LR/o;

    invoke-direct {v0, v1, v1}, LR/o;-><init>(FF)V

    sput-object v0, LR/d;->f:LR/o;

    new-instance v0, LR/p;

    invoke-direct {v0, v1, v1, v1}, LR/p;-><init>(FFF)V

    sput-object v0, LR/d;->g:LR/p;

    new-instance v0, LR/q;

    invoke-direct {v0, v1, v1, v1, v1}, LR/q;-><init>(FFFF)V

    sput-object v0, LR/d;->h:LR/q;

    const/16 v0, 0x5b

    new-array v0, v0, [F

    sput-object v0, LR/d;->i:[F

    new-instance v0, LN2/p;

    const/16 v1, 0x11

    invoke-direct {v0, v1}, LN2/p;-><init>(I)V

    new-instance v1, LR/F0;

    const/4 v2, 0x4

    invoke-direct {v1, v2}, LR/F0;-><init>(I)V

    new-instance v2, LR/E0;

    invoke-direct {v2, v0, v1}, LR/E0;-><init>(LK4/c;LK4/c;)V

    sput-object v2, LR/d;->j:LR/E0;

    new-instance v0, LN2/p;

    const/16 v1, 0x12

    invoke-direct {v0, v1}, LN2/p;-><init>(I)V

    new-instance v1, LN2/p;

    const/16 v2, 0x13

    invoke-direct {v1, v2}, LN2/p;-><init>(I)V

    new-instance v2, LR/E0;

    invoke-direct {v2, v0, v1}, LR/E0;-><init>(LK4/c;LK4/c;)V

    sput-object v2, LR/d;->k:LR/E0;

    new-instance v0, LN2/p;

    const/16 v1, 0x14

    invoke-direct {v0, v1}, LN2/p;-><init>(I)V

    new-instance v1, LN2/p;

    const/16 v2, 0x15

    invoke-direct {v1, v2}, LN2/p;-><init>(I)V

    new-instance v2, LR/E0;

    invoke-direct {v2, v0, v1}, LR/E0;-><init>(LK4/c;LK4/c;)V

    sput-object v2, LR/d;->l:LR/E0;

    new-instance v0, LN2/p;

    const/16 v1, 0x16

    invoke-direct {v0, v1}, LN2/p;-><init>(I)V

    new-instance v1, LN2/p;

    const/16 v2, 0x17

    invoke-direct {v1, v2}, LN2/p;-><init>(I)V

    new-instance v2, LR/E0;

    invoke-direct {v2, v0, v1}, LR/E0;-><init>(LK4/c;LK4/c;)V

    sput-object v2, LR/d;->m:LR/E0;

    new-instance v0, LN2/p;

    const/16 v1, 0x18

    invoke-direct {v0, v1}, LN2/p;-><init>(I)V

    new-instance v1, LN2/p;

    const/16 v2, 0x19

    invoke-direct {v1, v2}, LN2/p;-><init>(I)V

    new-instance v2, LR/E0;

    invoke-direct {v2, v0, v1}, LR/E0;-><init>(LK4/c;LK4/c;)V

    sput-object v2, LR/d;->n:LR/E0;

    new-instance v0, LN2/p;

    const/16 v1, 0x1a

    invoke-direct {v0, v1}, LN2/p;-><init>(I)V

    new-instance v1, LN2/p;

    const/16 v2, 0x1b

    invoke-direct {v1, v2}, LN2/p;-><init>(I)V

    new-instance v2, LR/E0;

    invoke-direct {v2, v0, v1}, LR/E0;-><init>(LK4/c;LK4/c;)V

    sput-object v2, LR/d;->o:LR/E0;

    new-instance v0, LN2/p;

    const/16 v1, 0x1c

    invoke-direct {v0, v1}, LN2/p;-><init>(I)V

    new-instance v1, LN2/p;

    const/16 v2, 0x1d

    invoke-direct {v1, v2}, LN2/p;-><init>(I)V

    new-instance v2, LR/E0;

    invoke-direct {v2, v0, v1}, LR/E0;-><init>(LK4/c;LK4/c;)V

    sput-object v2, LR/d;->p:LR/E0;

    new-instance v0, LR/F0;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LR/F0;-><init>(I)V

    new-instance v1, LR/F0;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, LR/F0;-><init>(I)V

    new-instance v2, LR/E0;

    invoke-direct {v2, v0, v1}, LR/E0;-><init>(LK4/c;LK4/c;)V

    sput-object v2, LR/d;->q:LR/E0;

    new-instance v0, LR/F0;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, LR/F0;-><init>(I)V

    new-instance v1, LR/F0;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, LR/F0;-><init>(I)V

    new-instance v2, LR/E0;

    invoke-direct {v2, v0, v1}, LR/E0;-><init>(LK4/c;LK4/c;)V

    sput-object v2, LR/d;->r:LR/E0;

    return-void
.end method

.method public static a(F)LR/c;
    .locals 4

    new-instance v0, LR/c;

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    sget-object v1, LR/d;->j:LR/E0;

    const v2, 0x3c23d70a    # 0.01f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    const/16 v3, 0x8

    invoke-direct {v0, p0, v1, v2, v3}, LR/c;-><init>(Ljava/lang/Object;LR/E0;Ljava/lang/Object;I)V

    return-object v0
.end method

.method public static b(IF)LR/m;
    .locals 10

    and-int/lit8 p0, p0, 0x2

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    move p1, v0

    :cond_0
    new-instance p0, LR/m;

    sget-object v2, LR/d;->j:LR/E0;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    new-instance v4, LR/n;

    invoke-direct {v4, p1}, LR/n;-><init>(F)V

    const-wide/high16 v5, -0x8000000000000000L

    const-wide/high16 v7, -0x8000000000000000L

    const/4 v9, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v9}, LR/m;-><init>(LR/E0;Ljava/lang/Object;LR/r;JJZ)V

    return-object p0
.end method

.method public static final c(LR/m;LR/h;JLK4/c;LD4/c;)Ljava/lang/Object;
    .locals 25

    move-object/from16 v9, p0

    move-object/from16 v0, p1

    move-object/from16 v1, p5

    instance-of v2, v1, LR/n0;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, LR/n0;

    iget v3, v2, LR/n0;->Q:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, LR/n0;->Q:I

    :goto_0
    move-object v10, v2

    goto :goto_1

    :cond_0
    new-instance v2, LR/n0;

    invoke-direct {v2, v1}, LD4/c;-><init>(LB4/d;)V

    goto :goto_0

    :goto_1
    iget-object v1, v10, LR/n0;->P:Ljava/lang/Object;

    sget-object v11, LC4/a;->I:LC4/a;

    iget v2, v10, LR/n0;->Q:I

    sget-object v12, Lh1/w0;->I:Lh1/w0;

    const/4 v13, 0x2

    const/4 v14, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v14, :cond_2

    if-ne v2, v13, :cond_1

    iget-object v2, v10, LR/n0;->O:Lkotlin/jvm/internal/u;

    iget-object v0, v10, LR/n0;->N:LK4/c;

    iget-object v3, v10, LR/n0;->M:LR/h;

    iget-object v4, v10, LR/n0;->L:LR/m;

    :try_start_0
    invoke-static {v1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v8, v0

    move-object v0, v3

    move v3, v13

    goto/16 :goto_4

    :catch_0
    move-exception v0

    move-object v9, v4

    goto/16 :goto_7

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v2, v10, LR/n0;->O:Lkotlin/jvm/internal/u;

    iget-object v0, v10, LR/n0;->N:LK4/c;

    iget-object v3, v10, LR/n0;->M:LR/h;

    iget-object v4, v10, LR/n0;->L:LR/m;

    :try_start_1
    invoke-static {v1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_0

    move-object v8, v0

    move-object v0, v3

    goto/16 :goto_4

    :cond_3
    invoke-static {v1}, LP3/g5;->b(Ljava/lang/Object;)V

    const-wide/16 v1, 0x0

    invoke-interface {v0, v1, v2}, LR/h;->c(J)Ljava/lang/Object;

    move-result-object v16

    invoke-interface {v0, v1, v2}, LR/h;->h(J)LR/r;

    move-result-object v18

    new-instance v15, Lkotlin/jvm/internal/u;

    invoke-direct {v15}, Ljava/lang/Object;-><init>()V

    const-wide/high16 v1, -0x8000000000000000L

    cmp-long v1, p2, v1

    iget-object v2, v10, LD4/c;->J:LB4/i;

    if-nez v1, :cond_7

    :try_start_2
    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v2}, LR/d;->j(LB4/i;)F

    move-result v7

    new-instance v8, LM2/d0;

    move-object v1, v8

    move-object v2, v15

    move-object/from16 v3, v16

    move-object/from16 v4, p1

    move-object/from16 v5, v18

    move-object/from16 v6, p0

    move-object v13, v8

    move-object/from16 v8, p4

    invoke-direct/range {v1 .. v8}, LM2/d0;-><init>(Lkotlin/jvm/internal/u;Ljava/lang/Object;LR/h;LR/r;LR/m;FLK4/c;)V

    iput-object v9, v10, LR/n0;->L:LR/m;

    iput-object v0, v10, LR/n0;->M:LR/h;

    move-object/from16 v8, p4

    iput-object v8, v10, LR/n0;->N:LK4/c;

    iput-object v15, v10, LR/n0;->O:Lkotlin/jvm/internal/u;

    iput v14, v10, LR/n0;->Q:I

    invoke-interface/range {p1 .. p1}, LR/h;->b()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {v10}, LD4/c;->q()LB4/i;

    move-result-object v1

    invoke-interface {v1, v12}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v1

    if-nez v1, :cond_4

    invoke-virtual {v10}, LD4/c;->q()LB4/i;

    move-result-object v1

    invoke-static {v1}, Lv0/b;->p(LB4/i;)Lv0/V;

    move-result-object v1

    invoke-interface {v1, v13, v10}, Lv0/V;->x(LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_2

    :cond_4
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    :cond_5
    new-instance v1, LF0/p;

    const/4 v2, 0x2

    invoke-direct {v1, v2, v13}, LF0/p;-><init>(ILK4/c;)V

    invoke-virtual {v10}, LD4/c;->q()LB4/i;

    move-result-object v2

    invoke-static {v2}, Lv0/b;->p(LB4/i;)Lv0/V;

    move-result-object v2

    invoke-interface {v2, v1, v10}, Lv0/V;->x(LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object v1
    :try_end_2
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_2} :catch_1

    :goto_2
    if-ne v1, v11, :cond_6

    return-object v11

    :cond_6
    move-object v4, v9

    move-object v2, v15

    goto :goto_4

    :goto_3
    move-object v2, v15

    goto/16 :goto_7

    :catch_1
    move-exception v0

    goto :goto_3

    :cond_7
    move-object/from16 v8, p4

    :try_start_3
    new-instance v13, LR/k;

    invoke-interface/range {p1 .. p1}, LR/h;->e()LR/E0;

    move-result-object v17

    invoke-interface/range {p1 .. p1}, LR/h;->f()Ljava/lang/Object;

    move-result-object v21

    new-instance v1, LR/m0;

    const/4 v3, 0x0

    invoke-direct {v1, v9, v3}, LR/m0;-><init>(LR/m;I)V
    :try_end_3
    .catch Ljava/util/concurrent/CancellationException; {:try_start_3 .. :try_end_3} :catch_3

    move-object v14, v15

    move-object v15, v13

    move-wide/from16 v19, p2

    move-wide/from16 v22, p2

    move-object/from16 v24, v1

    :try_start_4
    invoke-direct/range {v15 .. v24}, LR/k;-><init>(Ljava/lang/Object;LR/E0;LR/r;JLjava/lang/Object;JLK4/a;)V

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v2}, LR/d;->j(LB4/i;)F

    move-result v4

    move-object v1, v13

    move-wide/from16 v2, p2

    move-object/from16 v5, p1

    move-object/from16 v6, p0

    move-object/from16 v7, p4

    invoke-static/range {v1 .. v7}, LR/d;->i(LR/k;JFLR/h;LR/m;LK4/c;)V

    iput-object v13, v14, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;
    :try_end_4
    .catch Ljava/util/concurrent/CancellationException; {:try_start_4 .. :try_end_4} :catch_2

    move-object v4, v9

    move-object v2, v14

    :cond_8
    :goto_4
    :try_start_5
    iget-object v1, v2, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast v1, LR/k;

    iget-object v1, v1, LR/k;->i:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_b

    iget-object v1, v10, LD4/c;->J:LB4/i;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v1}, LR/d;->j(LB4/i;)F

    move-result v17

    new-instance v1, LI2/i;

    move-object v15, v1

    move-object/from16 v16, v2

    move-object/from16 v18, v0

    move-object/from16 v19, v4

    move-object/from16 v20, v8

    invoke-direct/range {v15 .. v20}, LI2/i;-><init>(Lkotlin/jvm/internal/u;FLR/h;LR/m;LK4/c;)V

    iput-object v4, v10, LR/n0;->L:LR/m;

    iput-object v0, v10, LR/n0;->M:LR/h;

    iput-object v8, v10, LR/n0;->N:LK4/c;

    iput-object v2, v10, LR/n0;->O:Lkotlin/jvm/internal/u;

    const/4 v3, 0x2

    iput v3, v10, LR/n0;->Q:I

    invoke-interface {v0}, LR/h;->b()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-virtual {v10}, LD4/c;->q()LB4/i;

    move-result-object v5

    invoke-interface {v5, v12}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v5

    if-nez v5, :cond_9

    invoke-virtual {v10}, LD4/c;->q()LB4/i;

    move-result-object v5

    invoke-static {v5}, Lv0/b;->p(LB4/i;)Lv0/V;

    move-result-object v5

    invoke-interface {v5, v1, v10}, Lv0/V;->x(LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_5

    :cond_9
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    :cond_a
    new-instance v5, LF0/p;

    const/4 v6, 0x2

    invoke-direct {v5, v6, v1}, LF0/p;-><init>(ILK4/c;)V

    invoke-virtual {v10}, LD4/c;->q()LB4/i;

    move-result-object v1

    invoke-static {v1}, Lv0/b;->p(LB4/i;)Lv0/V;

    move-result-object v1

    invoke-interface {v1, v5, v10}, Lv0/V;->x(LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object v1
    :try_end_5
    .catch Ljava/util/concurrent/CancellationException; {:try_start_5 .. :try_end_5} :catch_0

    :goto_5
    if-ne v1, v11, :cond_8

    return-object v11

    :cond_b
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :catch_2
    move-exception v0

    :goto_6
    move-object v2, v14

    goto :goto_7

    :catch_3
    move-exception v0

    move-object v14, v15

    goto :goto_6

    :goto_7
    iget-object v1, v2, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v1, LR/k;

    if-eqz v1, :cond_c

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v1, v1, LR/k;->i:Lv0/g0;

    invoke-virtual {v1, v3}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_c
    iget-object v1, v2, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v1, LR/k;

    if-eqz v1, :cond_d

    iget-wide v1, v1, LR/k;->g:J

    iget-wide v3, v9, LR/m;->L:J

    cmp-long v1, v1, v3

    if-nez v1, :cond_d

    const/4 v1, 0x0

    iput-boolean v1, v9, LR/m;->N:Z

    :cond_d
    throw v0
.end method

.method public static d(FFLR/D0;LK4/e;LD4/j;I)Ljava/lang/Object;
    .locals 15

    and-int/lit8 v0, p5, 0x8

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    const/4 v2, 0x0

    invoke-static {v1, v1, v2, v0}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v0

    move-object v3, v0

    goto :goto_0

    :cond_0
    move-object/from16 v3, p2

    :goto_0
    sget-object v0, LR/d;->j:LR/E0;

    new-instance v8, Ljava/lang/Float;

    move v2, p0

    invoke-direct {v8, p0}, Ljava/lang/Float;-><init>(F)V

    new-instance v6, Ljava/lang/Float;

    move/from16 v2, p1

    invoke-direct {v6, v2}, Ljava/lang/Float;-><init>(F)V

    new-instance v2, Ljava/lang/Float;

    invoke-direct {v2, v1}, Ljava/lang/Float;-><init>(F)V

    iget-object v1, v0, LR/E0;->a:LK4/c;

    invoke-interface {v1, v2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LR/r;

    if-nez v2, :cond_1

    invoke-interface {v1, v8}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LR/r;

    invoke-virtual {v1}, LR/r;->c()LR/r;

    move-result-object v2

    :cond_1
    move-object v1, v2

    new-instance v10, LR/o0;

    move-object v2, v10

    move-object v4, v0

    move-object v5, v8

    move-object v7, v1

    invoke-direct/range {v2 .. v7}, LR/o0;-><init>(LR/l;LR/E0;Ljava/lang/Object;Ljava/lang/Object;LR/r;)V

    new-instance v9, LR/m;

    const/16 v2, 0x38

    invoke-direct {v9, v0, v8, v1, v2}, LR/m;-><init>(LR/E0;Ljava/lang/Object;LR/r;I)V

    new-instance v13, LR/l0;

    const/4 v0, 0x0

    move-object/from16 v1, p3

    invoke-direct {v13, v0, v1}, LR/l0;-><init>(ILK4/e;)V

    const-wide/high16 v11, -0x8000000000000000L

    move-object/from16 v14, p4

    invoke-static/range {v9 .. v14}, LR/d;->c(LR/m;LR/h;JLK4/c;LD4/c;)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, LC4/a;->I:LC4/a;

    sget-object v2, Lx4/n;->a:Lx4/n;

    if-ne v0, v1, :cond_2

    goto :goto_1

    :cond_2
    move-object v0, v2

    :goto_1
    if-ne v0, v1, :cond_3

    move-object v2, v0

    :cond_3
    return-object v2
.end method

.method public static final e(LR/I;FFLR/E;Ljava/lang/String;Lv0/r;I)LR/F;
    .locals 5

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    and-int/lit16 p4, p6, 0x3fe

    const p6, 0x38000

    or-int/2addr p4, p6

    invoke-virtual {p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p6

    sget-object v0, Lv0/n;->a:Lv0/U;

    if-ne p6, v0, :cond_0

    new-instance p6, LR/F;

    invoke-direct {p6, p0, p1, p2, p3}, LR/F;-><init>(LR/I;Ljava/lang/Float;Ljava/lang/Float;LR/E;)V

    invoke-virtual {p5, p6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_0
    check-cast p6, LR/F;

    and-int/lit16 v1, p4, 0x380

    xor-int/lit16 v1, v1, 0x180

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/16 v4, 0x100

    if-le v1, v4, :cond_1

    invoke-virtual {p5, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    :cond_1
    and-int/lit16 p4, p4, 0x180

    if-ne p4, v4, :cond_2

    goto :goto_0

    :cond_2
    move v2, v3

    :cond_3
    :goto_0
    invoke-virtual {p5, p3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result p4

    or-int/2addr p4, v2

    invoke-virtual {p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez p4, :cond_4

    if-ne v1, v0, :cond_5

    :cond_4
    new-instance v1, LR/J;

    invoke-direct {v1, p1, p6, p2, p3}, LR/J;-><init>(Ljava/lang/Float;LR/F;Ljava/lang/Float;LR/E;)V

    invoke-virtual {p5, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v1, LK4/a;

    invoke-static {v1, p5}, Lv0/b;->g(LK4/a;Lv0/r;)V

    invoke-virtual {p5, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p2

    if-nez p1, :cond_6

    if-ne p2, v0, :cond_7

    :cond_6
    new-instance p2, LL2/n;

    const/4 p1, 0x4

    invoke-direct {p2, p0, p1, p6}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p5, p2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast p2, LK4/c;

    invoke-static {p6, p2, p5}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    return-object p6
.end method

.method public static final f(LR/m;Ljava/lang/Float;LR/l;ZLK4/c;LD4/j;)Ljava/lang/Object;
    .locals 8

    iget-object v1, p0, LR/m;->J:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v5

    iget-object v7, p0, LR/m;->K:LR/r;

    new-instance v1, LR/o0;

    iget-object v4, p0, LR/m;->I:LR/E0;

    move-object v2, v1

    move-object v3, p2

    move-object v6, p1

    invoke-direct/range {v2 .. v7}, LR/o0;-><init>(LR/l;LR/E0;Ljava/lang/Object;Ljava/lang/Object;LR/r;)V

    if-eqz p3, :cond_0

    iget-wide v2, p0, LR/m;->L:J

    goto :goto_0

    :cond_0
    const-wide/high16 v2, -0x8000000000000000L

    :goto_0
    move-object v0, p0

    move-object v4, p4

    move-object v5, p5

    invoke-static/range {v0 .. v5}, LR/d;->c(LR/m;LR/h;JLK4/c;LD4/c;)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, LC4/a;->I:LC4/a;

    if-ne v0, v1, :cond_1

    return-object v0

    :cond_1
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0
.end method

.method public static final g(LR/r;)LR/r;
    .locals 4

    invoke-virtual {p0}, LR/r;->c()LR/r;

    move-result-object v0

    invoke-virtual {v0}, LR/r;->b()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    invoke-virtual {p0, v2}, LR/r;->a(I)F

    move-result v3

    invoke-virtual {v0, v2, v3}, LR/r;->e(IF)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static h(LR/m;F)LR/m;
    .locals 11

    iget-object v0, p0, LR/m;->K:LR/r;

    check-cast v0, LR/n;

    iget v0, v0, LR/n;->a:F

    iget-wide v5, p0, LR/m;->L:J

    iget-wide v7, p0, LR/m;->M:J

    iget-boolean v9, p0, LR/m;->N:Z

    new-instance v10, LR/m;

    iget-object v2, p0, LR/m;->I:LR/E0;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    new-instance v4, LR/n;

    invoke-direct {v4, v0}, LR/n;-><init>(F)V

    move-object v1, v10

    invoke-direct/range {v1 .. v9}, LR/m;-><init>(LR/E0;Ljava/lang/Object;LR/r;JJZ)V

    return-object v10
.end method

.method public static final i(LR/k;JFLR/h;LR/m;LK4/c;)V
    .locals 2

    const/4 v0, 0x0

    cmpg-float v0, p3, v0

    if-nez v0, :cond_0

    invoke-interface {p4}, LR/h;->d()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, LR/k;->c:J

    sub-long v0, p1, v0

    long-to-float v0, v0

    div-float/2addr v0, p3

    float-to-long v0, v0

    :goto_0
    iput-wide p1, p0, LR/k;->g:J

    invoke-interface {p4, v0, v1}, LR/h;->c(J)Ljava/lang/Object;

    move-result-object p1

    iget-object p2, p0, LR/k;->e:Lv0/g0;

    invoke-virtual {p2, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-interface {p4, v0, v1}, LR/h;->h(J)LR/r;

    move-result-object p1

    iput-object p1, p0, LR/k;->f:LR/r;

    invoke-interface {p4, v0, v1}, LR/h;->g(J)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-wide p1, p0, LR/k;->g:J

    iput-wide p1, p0, LR/k;->h:J

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object p2, p0, LR/k;->i:Lv0/g0;

    invoke-virtual {p2, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_1
    invoke-static {p0, p5}, LR/d;->o(LR/k;LR/m;)V

    invoke-interface {p6, p0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static final j(LB4/i;)F
    .locals 1

    sget-object v0, LH0/c;->X:LH0/c;

    invoke-interface {p0, v0}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object p0

    check-cast p0, LH0/s;

    if-eqz p0, :cond_0

    invoke-interface {p0}, LH0/s;->n()F

    move-result p0

    goto :goto_0

    :cond_0
    const/high16 p0, 0x3f800000    # 1.0f

    :goto_0
    const/4 v0, 0x0

    cmpl-float v0, p0, v0

    if-ltz v0, :cond_1

    goto :goto_1

    :cond_1
    const-string v0, "negative scale factor"

    invoke-static {v0}, LR/S;->b(Ljava/lang/String;)V

    :goto_1
    return p0
.end method

.method public static k(LR/D0;LR/T;)LR/E;
    .locals 3

    const/4 v0, 0x0

    int-to-long v0, v0

    new-instance v2, LR/E;

    invoke-direct {v2, p0, p1, v0, v1}, LR/E;-><init>(LR/D0;LR/T;J)V

    return-object v2
.end method

.method public static final l(Ljava/lang/String;Lv0/r;)LR/I;
    .locals 1

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p0

    sget-object v0, Lv0/n;->a:Lv0/U;

    if-ne p0, v0, :cond_0

    new-instance p0, LR/I;

    invoke-direct {p0}, LR/I;-><init>()V

    invoke-virtual {p1, p0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_0
    check-cast p0, LR/I;

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, LR/I;->a(ILv0/r;)V

    return-object p0
.end method

.method public static m(FFLjava/lang/Object;I)LR/i0;
    .locals 1

    and-int/lit8 v0, p3, 0x1

    if-eqz v0, :cond_0

    const/high16 p0, 0x3f800000    # 1.0f

    :cond_0
    and-int/lit8 v0, p3, 0x2

    if-eqz v0, :cond_1

    const p1, 0x44bb8000    # 1500.0f

    :cond_1
    and-int/lit8 p3, p3, 0x4

    if-eqz p3, :cond_2

    const/4 p2, 0x0

    :cond_2
    new-instance p3, LR/i0;

    invoke-direct {p3, p0, p1, p2}, LR/i0;-><init>(FFLjava/lang/Object;)V

    return-object p3
.end method

.method public static n(IILR/x;I)LR/D0;
    .locals 1

    and-int/lit8 v0, p3, 0x1

    if-eqz v0, :cond_0

    const/16 p0, 0x12c

    :cond_0
    and-int/lit8 v0, p3, 0x2

    if-eqz v0, :cond_1

    const/4 p1, 0x0

    :cond_1
    and-int/lit8 p3, p3, 0x4

    if-eqz p3, :cond_2

    sget-object p2, LR/y;->a:LR/u;

    :cond_2
    new-instance p3, LR/D0;

    invoke-direct {p3, p0, p1, p2}, LR/D0;-><init>(IILR/x;)V

    return-object p3
.end method

.method public static final o(LR/k;LR/m;)V
    .locals 5

    iget-object v0, p0, LR/k;->e:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p1, LR/m;->J:Lv0/g0;

    invoke-virtual {v1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v0, p1, LR/m;->K:LR/r;

    iget-object v1, p0, LR/k;->f:LR/r;

    invoke-virtual {v0}, LR/r;->b()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    invoke-virtual {v1, v3}, LR/r;->a(I)F

    move-result v4

    invoke-virtual {v0, v3, v4}, LR/r;->e(IF)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    iget-wide v0, p0, LR/k;->h:J

    iput-wide v0, p1, LR/m;->M:J

    iget-wide v0, p0, LR/k;->g:J

    iput-wide v0, p1, LR/m;->L:J

    iget-object p0, p0, LR/k;->i:Lv0/g0;

    invoke-virtual {p0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    iput-boolean p0, p1, LR/m;->N:Z

    return-void
.end method
