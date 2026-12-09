.class public final synthetic LX2/z0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:J

.field public final synthetic J:Lv0/Y;


# direct methods
.method public synthetic constructor <init>(JLv0/Y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, LX2/z0;->I:J

    iput-object p3, p0, LX2/z0;->J:Lv0/Y;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 44

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, LY/q;

    move-object/from16 v15, p2

    check-cast v15, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-string v3, "$this$BoxWithConstraints"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v3, v2, 0x6

    if-nez v3, :cond_1

    invoke-virtual {v15, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x4

    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    :goto_0
    or-int/2addr v2, v3

    :cond_1
    and-int/lit8 v3, v2, 0x13

    const/16 v4, 0x12

    const/4 v9, 0x0

    const/4 v6, 0x1

    if-eq v3, v4, :cond_2

    move v3, v6

    goto :goto_1

    :cond_2
    move v3, v9

    :goto_1
    and-int/2addr v2, v6

    invoke-virtual {v15, v2, v3}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_a

    iget-wide v2, v0, LX2/z0;->I:J

    const-wide/16 v4, 0x0

    cmp-long v7, v2, v4

    if-lez v7, :cond_3

    iget-object v4, v0, LX2/z0;->J:Lv0/Y;

    invoke-interface {v4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    sub-long/2addr v4, v2

    :cond_3
    invoke-static {v4, v5}, LX2/r1;->k(J)Ljava/lang/String;

    move-result-object v27

    invoke-virtual/range {v27 .. v27}, Ljava/lang/String;->length()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x40933333    # 4.6f

    div-float/2addr v3, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-interface {v1}, LY/q;->a()F

    move-result v3

    const v4, 0x3ea3d70a    # 0.32f

    mul-float/2addr v3, v4

    invoke-interface {v1}, LY/q;->b()F

    move-result v1

    const v4, 0x3eae147b    # 0.34f

    mul-float/2addr v1, v4

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr v1, v2

    const-wide v2, 0x100000000L

    invoke-static {v2, v3, v1}, LO3/D;->c(JF)J

    move-result-wide v4

    sget-object v1, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v15, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LD1/c;

    invoke-interface {v1, v4, v5}, LD1/c;->q0(J)F

    move-result v1

    const v2, 0x3d23d70a    # 0.04f

    mul-float/2addr v1, v2

    sget-object v2, LH0/n;->a:LH0/n;

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    sget-object v7, Lv0/n;->a:Lv0/U;

    if-ne v3, v7, :cond_4

    new-instance v3, LV2/n;

    const/16 v7, 0x11

    invoke-direct {v3, v7}, LV2/n;-><init>(I)V

    invoke-virtual {v15, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    check-cast v3, LK4/c;

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v2

    sget-object v3, LH0/c;->I:LH0/h;

    invoke-static {v3, v9}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v3

    iget-wide v7, v15, Lv0/r;->T:J

    invoke-static {v7, v8}, Ljava/lang/Long;->hashCode(J)I

    move-result v7

    invoke-virtual {v15}, Lv0/r;->l()Lv0/l0;

    move-result-object v8

    invoke-static {v2, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v10, Lg1/k;->f:Lg1/j;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v10, Lg1/j;->b:Lg1/i;

    invoke-virtual {v15}, Lv0/r;->d0()V

    iget-boolean v11, v15, Lv0/r;->S:Z

    if-eqz v11, :cond_5

    invoke-virtual {v15, v10}, Lv0/r;->k(LK4/a;)V

    goto :goto_2

    :cond_5
    invoke-virtual {v15}, Lv0/r;->n0()V

    :goto_2
    sget-object v10, Lg1/j;->f:Lg1/h;

    invoke-static {v10, v3, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v8, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->g:Lg1/h;

    iget-boolean v8, v15, Lv0/r;->S:Z

    if-nez v8, :cond_6

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v8, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7

    :cond_6
    invoke-static {v7, v15, v7, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_7
    sget-object v3, Lg1/j;->d:Lg1/h;

    invoke-static {v3, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const v2, -0x1a6a4e3c

    invoke-virtual {v15, v2}, Lv0/r;->Z(I)V

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v2, v3}, [Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v2}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v28

    :goto_3
    invoke-interface/range {v28 .. v28}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface/range {v28 .. v28}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    sget-object v29, LO2/b;->b:Lr1/N;

    if-eqz v2, :cond_8

    new-instance v38, LQ0/g;

    const/16 v19, 0x0

    const/16 v20, 0x1

    const/16 v18, 0x0

    const/16 v21, 0x16

    move-object/from16 v16, v38

    move/from16 v17, v1

    invoke-direct/range {v16 .. v21}, LQ0/g;-><init>(FFIII)V

    const/16 v41, 0x0

    const/16 v42, 0x0

    const-wide/16 v30, 0x0

    const-wide/16 v32, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const-wide/16 v36, 0x0

    const-wide/16 v39, 0x0

    const v43, 0xffbfff

    invoke-static/range {v29 .. v43}, Lr1/N;->a(Lr1/N;JJLv1/y;Lv1/n;JLQ0/g;JLr1/w;LC1/i;I)Lr1/N;

    move-result-object v2

    move-object/from16 v22, v2

    goto :goto_4

    :cond_8
    move-object/from16 v22, v29

    :goto_4
    sget-object v16, Lv1/y;->P:Lv1/y;

    sget-wide v29, LO2/a;->g:J

    const/16 v21, 0x0

    const v24, 0x30180

    const/4 v3, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x0

    const/16 v25, 0xd80

    const v26, 0xcbd2

    move-object/from16 v2, v27

    move-wide/from16 v31, v4

    move-wide/from16 v4, v29

    move-wide/from16 v6, v31

    move-object/from16 v9, v16

    move-object/from16 p1, v15

    move-wide/from16 v15, v31

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v15, p1

    move-wide/from16 v4, v31

    const/4 v6, 0x1

    const/4 v9, 0x0

    goto :goto_3

    :cond_9
    move v3, v9

    move-object v2, v15

    invoke-virtual {v2, v3}, Lv0/r;->p(Z)V

    const/4 v1, 0x1

    invoke-virtual {v2, v1}, Lv0/r;->p(Z)V

    goto :goto_5

    :cond_a
    move-object v2, v15

    invoke-virtual {v2}, Lv0/r;->U()V

    :goto_5
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
