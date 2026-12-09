.class public final synthetic LV2/T;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Z

.field public final synthetic J:Lv0/Y;

.field public final synthetic K:LV2/h0;

.field public final synthetic L:Z

.field public final synthetic M:LJ2/g;

.field public final synthetic N:Ljava/lang/String;

.field public final synthetic O:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(ZLv0/Y;LV2/h0;ZLJ2/g;Ljava/lang/String;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, LV2/T;->I:Z

    iput-object p2, p0, LV2/T;->J:Lv0/Y;

    iput-object p3, p0, LV2/T;->K:LV2/h0;

    iput-boolean p4, p0, LV2/T;->L:Z

    iput-object p5, p0, LV2/T;->M:LJ2/g;

    iput-object p6, p0, LV2/T;->N:Ljava/lang/String;

    iput-object p7, p0, LV2/T;->O:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 75

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    check-cast v3, Lv0/r;

    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    and-int/lit8 v2, v1, 0x3

    const/4 v14, 0x1

    const/4 v15, 0x2

    if-eq v2, v15, :cond_0

    move v2, v14

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    and-int/2addr v1, v14

    invoke-virtual {v3, v1, v2}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_1b

    sget-object v1, LH0/n;->a:LH0/n;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v1, v13}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    const/16 v5, 0x1c

    int-to-float v5, v5

    invoke-static {v5}, Le0/g;->b(F)Le0/f;

    move-result-object v5

    invoke-static {v2, v5}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    const-wide v5, 0xff1c1c1eL

    invoke-static {v5, v6}, LO0/q;->d(J)J

    move-result-wide v5

    sget-object v12, LO0/q;->a:LO0/L;

    invoke-static {v2, v5, v6, v12}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    const/16 v5, 0x14

    int-to-float v5, v5

    invoke-static {v2, v5}, Landroidx/compose/foundation/layout/b;->h(LH0/q;F)LH0/q;

    move-result-object v2

    const/16 v5, 0x10

    int-to-float v10, v5

    invoke-static {v10}, LY/i;->g(F)LY/g;

    move-result-object v5

    sget-object v6, LH0/c;->U:LH0/f;

    const/4 v11, 0x6

    invoke-static {v5, v6, v3, v11}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v5

    iget-wide v6, v3, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual {v3}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v2, v3}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v8, Lg1/k;->f:Lg1/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v9, Lg1/j;->b:Lg1/i;

    invoke-virtual {v3}, Lv0/r;->d0()V

    iget-boolean v8, v3, Lv0/r;->S:Z

    if-eqz v8, :cond_1

    invoke-virtual {v3, v9}, Lv0/r;->k(LK4/a;)V

    goto :goto_1

    :cond_1
    invoke-virtual {v3}, Lv0/r;->n0()V

    :goto_1
    sget-object v8, Lg1/j;->f:Lg1/h;

    invoke-static {v8, v5, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->e:Lg1/h;

    invoke-static {v5, v7, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->g:Lg1/h;

    iget-boolean v4, v3, Lv0/r;->S:Z

    if-nez v4, :cond_2

    invoke-virtual {v3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v4, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    :cond_2
    invoke-static {v6, v3, v6, v7}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_3
    sget-object v4, Lg1/j;->d:Lg1/h;

    invoke-static {v4, v2, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v11, v0, LV2/T;->I:Z

    if-eqz v11, :cond_4

    const-string v2, "name"

    :goto_2
    move-object/from16 v21, v2

    goto :goto_3

    :cond_4
    const-string v2, "username"

    goto :goto_2

    :goto_3
    sget-object v22, LO2/b;->g:Lr1/N;

    sget-wide v26, LO2/a;->i:J

    const/16 v20, 0x0

    const/16 v23, 0x180

    const/4 v2, 0x0

    const-wide/16 v16, 0x0

    move-object/from16 v28, v5

    move-wide/from16 v5, v16

    const/16 v16, 0x0

    move-object/from16 v29, v7

    move-object/from16 v7, v16

    move-object/from16 v30, v8

    move-object/from16 v8, v16

    move-object/from16 v31, v9

    move-object/from16 v9, v16

    const-wide/16 v16, 0x0

    move/from16 v32, v10

    move/from16 v33, v11

    move-wide/from16 v10, v16

    const/16 v16, 0x0

    move-object/from16 v34, v12

    move-object/from16 v12, v16

    move-object/from16 v13, v16

    const-wide/16 v16, 0x0

    move/from16 v35, v15

    move-wide/from16 v14, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/high16 v24, 0x180000

    const v25, 0xfffa

    move-object/from16 v36, v1

    move-object/from16 v1, v21

    move-object/from16 p1, v3

    move-object/from16 v38, v4

    move-wide/from16 v3, v26

    move-object/from16 v21, v22

    move-object/from16 v22, p1

    invoke-static/range {v1 .. v25}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v15, v36

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v15, v7}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v1

    invoke-static/range {v32 .. v32}, Le0/g;->b(F)Le0/f;

    move-result-object v2

    invoke-static {v1, v2}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v1

    sget-wide v2, LO2/a;->c:J

    move-object/from16 v6, v34

    invoke-static {v1, v2, v3, v6}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    const/16 v2, 0xe

    int-to-float v2, v2

    move/from16 v3, v32

    invoke-static {v1, v3, v2}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v1

    sget-object v3, LH0/c;->I:LH0/h;

    const/4 v14, 0x0

    invoke-static {v3, v14}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v2

    move-object/from16 v13, p1

    iget-wide v4, v13, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual {v13}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v1, v13}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    invoke-virtual {v13}, Lv0/r;->d0()V

    iget-boolean v8, v13, Lv0/r;->S:Z

    if-eqz v8, :cond_5

    move-object/from16 v12, v31

    invoke-virtual {v13, v12}, Lv0/r;->k(LK4/a;)V

    :goto_4
    move-object/from16 v11, v30

    goto :goto_5

    :cond_5
    move-object/from16 v12, v31

    invoke-virtual {v13}, Lv0/r;->n0()V

    goto :goto_4

    :goto_5
    invoke-static {v11, v2, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v10, v28

    invoke-static {v10, v5, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v2, v13, Lv0/r;->S:Z

    if-nez v2, :cond_6

    invoke-virtual {v13}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    :cond_6
    move-object/from16 v9, v29

    goto :goto_7

    :cond_7
    move-object/from16 v9, v29

    :goto_6
    move-object/from16 v8, v38

    goto :goto_8

    :goto_7
    invoke-static {v4, v13, v4, v9}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_6

    :goto_8
    invoke-static {v8, v1, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-object v1, v0, LV2/T;->J:Lv0/Y;

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v17, v2

    check-cast v17, Ljava/lang/String;

    new-instance v21, Lr1/N;

    sget-wide v37, LO0/u;->c:J

    const/16 v2, 0x11

    invoke-static {v2}, LO3/D;->b(I)J

    move-result-wide v39

    const/16 v49, 0x0

    const/16 v50, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const-wide/16 v43, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const-wide/16 v47, 0x0

    const v51, 0xfffffc

    move-object/from16 v36, v21

    invoke-direct/range {v36 .. v51}, Lr1/N;-><init>(JJLv1/y;Lv1/n;JLC1/l;IJLr1/w;LC1/i;I)V

    new-instance v5, LO0/S;

    move-object/from16 v30, v11

    move-object/from16 v31, v12

    sget-wide v11, LO2/a;->g:J

    invoke-direct {v5, v11, v12}, LO0/S;-><init>(J)V

    new-instance v4, Lf0/S;

    move/from16 v2, v33

    if-eqz v2, :cond_8

    move/from16 v7, v35

    goto :goto_9

    :cond_8
    move v7, v14

    :goto_9
    const/16 v2, 0x7e

    move-wide/from16 p1, v11

    const/4 v12, 0x0

    invoke-direct {v4, v7, v12, v14, v2}, Lf0/S;-><init>(ILjava/lang/Boolean;II)V

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v15, v7}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v22

    invoke-virtual {v13, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v13}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    sget-object v14, Lv0/n;->a:Lv0/U;

    if-nez v2, :cond_9

    if-ne v11, v14, :cond_a

    :cond_9
    new-instance v11, LI2/h;

    const/16 v2, 0xe

    invoke-direct {v11, v1, v2}, LI2/h;-><init>(Lv0/Y;I)V

    invoke-virtual {v13, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    move-object v2, v11

    check-cast v2, LK4/c;

    move/from16 v1, v33

    const/16 v16, 0x0

    const v18, 0x6030180

    const/4 v11, 0x0

    move-object/from16 v23, v4

    move v4, v11

    move-object/from16 v24, v5

    move v5, v11

    const/4 v11, 0x0

    move-object/from16 v52, v8

    move-object v8, v11

    const/4 v11, 0x1

    move-object/from16 v53, v9

    move v9, v11

    const/4 v11, 0x0

    move-object/from16 v54, v10

    move v10, v11

    move-wide/from16 v28, p1

    move-object/from16 v55, v30

    const/16 v19, 0x0

    move-object/from16 v56, v31

    move-object/from16 v12, v19

    move-object/from16 p1, v13

    move-object/from16 v13, v19

    move-object/from16 v57, v14

    move-object/from16 v14, v19

    const/16 v19, 0x6000

    const v20, 0xbe98

    move/from16 v58, v1

    move-object/from16 v1, v17

    move-object/from16 v59, v3

    move-object/from16 v3, v22

    move-object/from16 v60, v6

    move-object/from16 v6, v21

    move-object/from16 v7, v23

    move-object/from16 v61, v15

    move-object/from16 v15, v24

    move-object/from16 v17, p1

    invoke-static/range {v1 .. v20}, Lf0/i;->a(Ljava/lang/String;LK4/c;LH0/q;ZZLr1/N;Lf0/S;Lf0/Q;ZIILD/c;LK4/c;LW/i;LO0/q;LK4/f;Lv0/r;III)V

    move-object/from16 v5, p1

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Lv0/r;->p(Z)V

    move/from16 v3, v58

    if-nez v3, :cond_b

    const v1, -0x7d4b0e6

    invoke-virtual {v5, v1}, Lv0/r;->Z(I)V

    const/16 v1, 0xd

    invoke-static {v1}, LO3/D;->b(I)J

    move-result-wide v30

    sget-wide v33, LO2/a;->j:J

    const/16 v21, 0x0

    const/16 v23, 0xd86

    const-string v1, "2\u201324 characters: letters, digits, _ and ."

    const/4 v2, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v24, 0x0

    const v25, 0x1fff2

    move/from16 v62, v3

    move-wide/from16 v3, v33

    move-object/from16 p1, v5

    move-wide/from16 v5, v30

    move-object/from16 v22, p1

    invoke-static/range {v1 .. v25}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v3, p1

    const/4 v4, 0x0

    :goto_a
    invoke-virtual {v3, v4}, Lv0/r;->p(Z)V

    move-object/from16 v14, v61

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_b

    :cond_b
    move/from16 v62, v3

    move-object v3, v5

    const/4 v4, 0x0

    const v1, -0x827307f

    invoke-virtual {v3, v1}, Lv0/r;->Z(I)V

    goto :goto_a

    :goto_b
    invoke-static {v14, v1}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v1

    const/16 v2, 0xc

    int-to-float v15, v2

    new-instance v2, LY/g;

    new-instance v5, LB4/b;

    const/16 v6, 0xd

    invoke-direct {v5, v6}, LB4/b;-><init>(I)V

    invoke-direct {v2, v15, v5}, LY/g;-><init>(FLK4/e;)V

    sget-object v5, LH0/c;->R:LH0/g;

    const/4 v6, 0x6

    invoke-static {v2, v5, v3, v6}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v2

    iget-wide v5, v3, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    invoke-virtual {v3}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    invoke-static {v1, v3}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    invoke-virtual {v3}, Lv0/r;->d0()V

    iget-boolean v7, v3, Lv0/r;->S:Z

    if-eqz v7, :cond_c

    move-object/from16 v13, v56

    invoke-virtual {v3, v13}, Lv0/r;->k(LK4/a;)V

    :goto_c
    move-object/from16 v12, v55

    goto :goto_d

    :cond_c
    move-object/from16 v13, v56

    invoke-virtual {v3}, Lv0/r;->n0()V

    goto :goto_c

    :goto_d
    invoke-static {v12, v2, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v10, v54

    invoke-static {v10, v6, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v2, v3, Lv0/r;->S:Z

    if-nez v2, :cond_d

    invoke-virtual {v3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v2, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    :cond_d
    move-object/from16 v11, v53

    goto :goto_e

    :cond_e
    move-object/from16 v9, v52

    move-object/from16 v11, v53

    goto :goto_f

    :goto_e
    invoke-static {v5, v3, v5, v11}, LA/f;->t(ILv0/r;ILg1/h;)V

    move-object/from16 v9, v52

    :goto_f
    invoke-static {v9, v1, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Le0/g;->a()Le0/f;

    move-result-object v1

    invoke-static {v14, v1}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v1

    const-wide v30, 0xff2a2a2eL

    invoke-static/range {v30 .. v31}, LO0/q;->d(J)J

    move-result-wide v5

    move-object/from16 v8, v60

    invoke-static {v1, v5, v6, v8}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    iget-object v7, v0, LV2/T;->K:LV2/h0;

    invoke-virtual {v3, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v6, v57

    if-nez v2, :cond_f

    if-ne v5, v6, :cond_10

    :cond_f
    new-instance v5, LV2/S;

    const/4 v2, 0x1

    invoke-direct {v5, v7, v2}, LV2/S;-><init>(LV2/h0;I)V

    invoke-virtual {v3, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    check-cast v5, LK4/a;

    const/4 v2, 0x3

    move-object/from16 v36, v14

    const/4 v14, 0x0

    invoke-static {v1, v4, v14, v5, v2}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v1

    const/16 v5, 0x16

    int-to-float v5, v5

    invoke-static {v1, v5, v15}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v1

    move-object/from16 v14, v59

    invoke-static {v14, v4}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v2

    move/from16 v16, v5

    iget-wide v4, v3, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual {v3}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v1, v3}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    invoke-virtual {v3}, Lv0/r;->d0()V

    move-object/from16 v57, v6

    iget-boolean v6, v3, Lv0/r;->S:Z

    if-eqz v6, :cond_11

    invoke-virtual {v3, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_10

    :cond_11
    invoke-virtual {v3}, Lv0/r;->n0()V

    :goto_10
    invoke-static {v12, v2, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v10, v5, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v2, v3, Lv0/r;->S:Z

    if-nez v2, :cond_12

    invoke-virtual {v3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_13

    :cond_12
    invoke-static {v4, v3, v4, v11}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_13
    invoke-static {v9, v1, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v32, LO2/b;->f:Lr1/N;

    const/16 v20, 0x0

    const/16 v23, 0x186

    const-string v1, "cancel"

    const/4 v2, 0x0

    const/4 v4, 0x3

    const-wide/16 v5, 0x0

    move/from16 v64, v16

    move-object/from16 v63, v57

    const/16 v16, 0x0

    move-object/from16 v65, v7

    move-object/from16 v7, v16

    move-object/from16 v66, v8

    move-object/from16 v8, v16

    move-object/from16 v67, v9

    move-object/from16 v9, v16

    const-wide/16 v16, 0x0

    move-object/from16 v68, v10

    move-object/from16 v69, v11

    move-wide/from16 v10, v16

    const/16 v16, 0x0

    move-object/from16 v70, v12

    move-object/from16 v12, v16

    move-object/from16 v71, v13

    move-object/from16 v13, v16

    const-wide/16 v16, 0x0

    move-object/from16 v73, v14

    move/from16 v74, v15

    move-object/from16 v72, v36

    move-wide/from16 v14, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/high16 v24, 0x180000

    const v25, 0xfffa

    move-object/from16 p1, v3

    move-wide/from16 v3, v26

    move-object/from16 v21, v32

    move-object/from16 v22, p1

    invoke-static/range {v1 .. v25}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v3, p1

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lv0/r;->p(Z)V

    invoke-static {}, Le0/g;->a()Le0/f;

    move-result-object v1

    move-object/from16 v2, v72

    invoke-static {v2, v1}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v1

    iget-boolean v2, v0, LV2/T;->L:Z

    if-eqz v2, :cond_14

    move-wide/from16 v11, v28

    :goto_11
    move-object/from16 v5, v66

    goto :goto_12

    :cond_14
    invoke-static/range {v30 .. v31}, LO0/q;->d(J)J

    move-result-wide v11

    goto :goto_11

    :goto_12
    invoke-static {v1, v11, v12, v5}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    invoke-virtual {v3, v2}, Lv0/r;->g(Z)Z

    move-result v5

    move/from16 v6, v62

    invoke-virtual {v3, v6}, Lv0/r;->g(Z)Z

    move-result v7

    or-int/2addr v5, v7

    iget-object v7, v0, LV2/T;->M:LJ2/g;

    invoke-virtual {v3, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    or-int/2addr v5, v8

    iget-object v8, v0, LV2/T;->N:Ljava/lang/String;

    invoke-virtual {v3, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v5, v9

    move-object/from16 v9, v65

    invoke-virtual {v3, v9}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v10

    or-int/2addr v5, v10

    iget-object v10, v0, LV2/T;->O:Landroid/content/Context;

    invoke-virtual {v3, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    or-int/2addr v5, v11

    invoke-virtual {v3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v5, :cond_15

    move-object/from16 v5, v63

    if-ne v11, v5, :cond_16

    :cond_15
    new-instance v11, LV2/U;

    move-object/from16 v16, v11

    move/from16 v17, v2

    move/from16 v18, v6

    move-object/from16 v19, v7

    move-object/from16 v20, v8

    move-object/from16 v21, v9

    move-object/from16 v22, v10

    invoke-direct/range {v16 .. v22}, LV2/U;-><init>(ZZLJ2/g;Ljava/lang/String;LV2/h0;Landroid/content/Context;)V

    invoke-virtual {v3, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_16
    check-cast v11, LK4/a;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x3

    invoke-static {v1, v5, v6, v11, v7}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v1

    move/from16 v7, v64

    move/from16 v6, v74

    invoke-static {v1, v7, v6}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v1

    move-object/from16 v6, v73

    invoke-static {v6, v5}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v5

    iget-wide v6, v3, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual {v3}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v1, v3}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    invoke-virtual {v3}, Lv0/r;->d0()V

    iget-boolean v8, v3, Lv0/r;->S:Z

    if-eqz v8, :cond_17

    move-object/from16 v8, v71

    invoke-virtual {v3, v8}, Lv0/r;->k(LK4/a;)V

    :goto_13
    move-object/from16 v8, v70

    goto :goto_14

    :cond_17
    invoke-virtual {v3}, Lv0/r;->n0()V

    goto :goto_13

    :goto_14
    invoke-static {v8, v5, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v5, v68

    invoke-static {v5, v7, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v5, v3, Lv0/r;->S:Z

    if-nez v5, :cond_18

    invoke-virtual {v3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v5, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_19

    :cond_18
    move-object/from16 v5, v69

    goto :goto_16

    :cond_19
    :goto_15
    move-object/from16 v5, v67

    goto :goto_17

    :goto_16
    invoke-static {v6, v3, v6, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_15

    :goto_17
    invoke-static {v5, v1, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    if-eqz v2, :cond_1a

    sget-wide v1, LO0/u;->b:J

    :goto_18
    move-wide/from16 v21, v1

    goto :goto_19

    :cond_1a
    sget-wide v1, LO2/a;->j:J

    goto :goto_18

    :goto_19
    const/16 v20, 0x0

    const/16 v23, 0x6

    const-string v1, "save"

    const/4 v2, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/high16 v24, 0x180000

    const v25, 0xfffa

    move-object/from16 p1, v3

    move-wide/from16 v3, v21

    move-object/from16 v21, v32

    move-object/from16 v22, p1

    invoke-static/range {v1 .. v25}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v1, p1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    goto :goto_1a

    :cond_1b
    move-object v1, v3

    invoke-virtual {v1}, Lv0/r;->U()V

    :goto_1a
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
