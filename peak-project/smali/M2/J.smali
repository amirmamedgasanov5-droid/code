.class public final LM2/J;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:F

.field public N:F

.field public O:J

.field public P:I

.field public final synthetic Q:LK4/a;

.field public final synthetic R:LM2/L;

.field public final synthetic S:LK4/a;


# direct methods
.method public constructor <init>(LK4/a;LM2/L;LK4/a;LB4/d;)V
    .locals 0

    iput-object p1, p0, LM2/J;->Q:LK4/a;

    iput-object p2, p0, LM2/J;->R:LM2/L;

    iput-object p3, p0, LM2/J;->S:LK4/a;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, LM2/J;

    iget-object v0, p0, LM2/J;->R:LM2/L;

    iget-object v1, p0, LM2/J;->S:LK4/a;

    iget-object v2, p0, LM2/J;->Q:LK4/a;

    invoke-direct {p2, v2, v0, v1, p1}, LM2/J;-><init>(LK4/a;LM2/L;LK4/a;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LM2/J;->P:I

    iget-object v3, v0, LD4/c;->J:LB4/i;

    iget-object v4, v0, LM2/J;->Q:LK4/a;

    const/4 v5, 0x0

    const/4 v6, 0x3

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v8, :cond_2

    if-eq v2, v7, :cond_1

    if-ne v2, v6, :cond_0

    iget-wide v9, v0, LM2/J;->O:J

    iget v2, v0, LM2/J;->N:F

    iget v11, v0, LM2/J;->M:F

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v12, p1

    goto/16 :goto_4

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget v2, v0, LM2/J;->N:F

    iget v9, v0, LM2/J;->M:F

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move v10, v9

    move-object/from16 v9, p1

    goto :goto_2

    :cond_2
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    :goto_0
    new-instance v2, LM2/f;

    iget-object v9, v0, LM2/J;->S:LK4/a;

    const/4 v10, 0x1

    invoke-direct {v2, v9, v10}, LM2/f;-><init>(LK4/a;I)V

    invoke-static {v2}, Lv0/b;->z(LK4/a;)LX4/l;

    move-result-object v2

    new-instance v9, LX4/l;

    invoke-direct {v9, v2}, LX4/l;-><init>(LX4/e;)V

    iput v8, v0, LM2/J;->P:I

    invoke-static {v9, v0}, LX4/F;->h(LX4/l;LD4/c;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_4

    return-object v1

    :cond_4
    :goto_1
    invoke-interface {v4}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    new-instance v9, LE0/g;

    const/16 v10, 0xe

    invoke-direct {v9, v10}, LE0/g;-><init>(I)V

    iput v5, v0, LM2/J;->M:F

    iput v2, v0, LM2/J;->N:F

    iput v7, v0, LM2/J;->P:I

    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v3}, Lv0/b;->p(LB4/i;)Lv0/V;

    move-result-object v10

    invoke-interface {v10, v9, v0}, Lv0/V;->x(LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v1, :cond_5

    return-object v1

    :cond_5
    move v10, v5

    :goto_2
    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    move-wide/from16 v17, v11

    move v11, v10

    move-wide/from16 v9, v17

    :goto_3
    new-instance v12, LE0/g;

    const/16 v13, 0xe

    invoke-direct {v12, v13}, LE0/g;-><init>(I)V

    iput v11, v0, LM2/J;->M:F

    iput v2, v0, LM2/J;->N:F

    iput-wide v9, v0, LM2/J;->O:J

    iput v6, v0, LM2/J;->P:I

    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v3}, Lv0/b;->p(LB4/i;)Lv0/V;

    move-result-object v13

    invoke-interface {v13, v12, v0}, Lv0/V;->x(LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v1, :cond_6

    return-object v1

    :cond_6
    :goto_4
    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->longValue()J

    move-result-wide v12

    sub-long v9, v12, v9

    long-to-float v9, v9

    const v10, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v9, v10

    const v10, 0x3d088889

    invoke-static {v9, v10}, LO3/y3;->b(FF)F

    move-result v9

    invoke-interface {v4}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->floatValue()F

    move-result v10

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    const/high16 v14, 0x43be0000    # 380.0f

    div-float v15, v10, v14

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v15, v6}, LO3/y3;->b(FF)F

    move-result v15

    const v16, 0x3de147ae    # 0.11f

    mul-float v15, v15, v16

    sub-float v2, v10, v2

    div-float/2addr v2, v14

    const/high16 v14, 0x40c00000    # 6.0f

    mul-float/2addr v2, v14

    add-float/2addr v2, v11

    iget-object v11, v0, LM2/J;->R:LM2/L;

    iget-object v14, v11, LM2/L;->a:Lv0/c0;

    invoke-virtual {v14}, Lv0/c0;->h()F

    move-result v14

    sub-float/2addr v14, v15

    const/high16 v15, -0x3c420000    # -380.0f

    mul-float/2addr v14, v15

    const/high16 v15, 0x41300000    # 11.0f

    mul-float/2addr v15, v2

    sub-float/2addr v14, v15

    mul-float/2addr v14, v9

    add-float/2addr v2, v14

    iget-object v11, v11, LM2/L;->a:Lv0/c0;

    invoke-virtual {v11}, Lv0/c0;->h()F

    move-result v14

    mul-float/2addr v9, v2

    add-float/2addr v9, v14

    const v14, -0x4253f7ce    # -0.08400001f

    const v15, 0x3e0f5c29    # 0.14f

    invoke-static {v9, v14, v15}, LO3/y3;->d(FFF)F

    move-result v9

    invoke-virtual {v11, v9}, Lv0/c0;->i(F)V

    cmpg-float v6, v10, v6

    if-gez v6, :cond_7

    invoke-virtual {v11}, Lv0/c0;->h()F

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const v9, 0x3b03126f    # 0.002f

    cmpg-float v6, v6, v9

    if-gez v6, :cond_7

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const v9, 0x3ca3d70a    # 0.02f

    cmpg-float v6, v6, v9

    if-gez v6, :cond_7

    invoke-virtual {v11, v5}, Lv0/c0;->i(F)V

    const/4 v6, 0x3

    goto/16 :goto_0

    :cond_7
    move v11, v2

    move v2, v10

    move-wide v9, v12

    const/4 v6, 0x3

    goto/16 :goto_3
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LM2/J;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LM2/J;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LM2/J;->h(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, LC4/a;->I:LC4/a;

    return-object p1
.end method
