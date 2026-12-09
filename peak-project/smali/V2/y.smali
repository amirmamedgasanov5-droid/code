.class public abstract LV2/y;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J

.field public static final synthetic b:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0xff1c1c1eL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LV2/y;->a:J

    return-void
.end method

.method public static final a(LV2/l;LH0/q;Lv0/r;I)V
    .locals 46

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v6, p2

    move/from16 v7, p3

    const-string v2, "award"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v2, 0x269f4929

    invoke-virtual {v6, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, v7, 0x6

    const/4 v3, 0x4

    if-nez v2, :cond_1

    invoke-virtual {v6, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v2, v7

    goto :goto_1

    :cond_1
    move v2, v7

    :goto_1
    and-int/lit8 v4, v7, 0x30

    if-nez v4, :cond_3

    invoke-virtual {v6, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x20

    goto :goto_2

    :cond_2
    const/16 v4, 0x10

    :goto_2
    or-int/2addr v2, v4

    :cond_3
    and-int/lit8 v4, v2, 0x13

    const/16 v8, 0x12

    const/4 v15, 0x0

    if-eq v4, v8, :cond_4

    const/4 v4, 0x1

    goto :goto_3

    :cond_4
    move v4, v15

    :goto_3
    and-int/lit8 v8, v2, 0x1

    invoke-virtual {v6, v8, v4}, Lv0/r;->R(IZ)Z

    move-result v4

    if-eqz v4, :cond_12

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    sget-object v8, Lv0/n;->a:Lv0/U;

    if-ne v4, v8, :cond_5

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v4}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v4

    invoke-virtual {v6, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v4, Lv0/Y;

    sget-object v9, Lx4/n;->a:Lx4/n;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v8, :cond_6

    new-instance v10, LV2/t;

    const/4 v11, 0x0

    invoke-direct {v10, v4, v11}, LV2/t;-><init>(Lv0/Y;LB4/d;)V

    invoke-virtual {v6, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast v10, LK4/e;

    invoke-static {v10, v9, v6}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-interface {v4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-virtual/range {p0 .. p0}, LV2/l;->b()F

    move-result v4

    goto :goto_4

    :cond_7
    const/4 v4, 0x0

    :goto_4
    sget-object v9, LR/y;->a:LR/u;

    new-instance v10, LR/D0;

    const/16 v11, 0x320

    const/16 v12, 0x96

    invoke-direct {v10, v11, v12, v9}, LR/D0;-><init>(IILR/x;)V

    const/16 v9, 0xc00

    const-string v11, "awardBar"

    invoke-static {v4, v10, v11, v6, v9}, LR/g;->b(FLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v27

    const/16 v4, 0x64

    int-to-float v4, v4

    invoke-static {v1, v4}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v4

    const/16 v9, 0x18

    int-to-float v9, v9

    invoke-static {v9}, Le0/g;->b(F)Le0/f;

    move-result-object v9

    invoke-static {v4, v9}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v4

    sget-object v14, LO0/q;->a:LO0/L;

    sget-wide v9, LV2/y;->a:J

    invoke-static {v4, v9, v10, v14}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v4

    and-int/lit8 v2, v2, 0xe

    if-ne v2, v3, :cond_8

    const/4 v2, 0x1

    goto :goto_5

    :cond_8
    move v2, v15

    :goto_5
    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_9

    if-ne v3, v8, :cond_a

    :cond_9
    new-instance v3, LV2/s;

    const/4 v2, 0x0

    invoke-direct {v3, v0, v2}, LV2/s;-><init>(LV2/l;I)V

    invoke-virtual {v6, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    check-cast v3, LK4/c;

    invoke-static {v4, v3}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v2

    sget-object v4, LH0/c;->I:LH0/h;

    invoke-static {v4, v15}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v3

    iget-wide v8, v6, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v2, v6}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v10, Lg1/k;->f:Lg1/j;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v13, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v10, v6, Lv0/r;->S:Z

    if-eqz v10, :cond_b

    invoke-virtual {v6, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_6

    :cond_b
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_6
    sget-object v11, Lg1/j;->f:Lg1/h;

    invoke-static {v11, v3, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v12, Lg1/j;->e:Lg1/h;

    invoke-static {v12, v9, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v10, Lg1/j;->g:Lg1/h;

    iget-boolean v3, v6, Lv0/r;->S:Z

    if-nez v3, :cond_c

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v3, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d

    :cond_c
    invoke-static {v8, v6, v8, v10}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_d
    sget-object v9, Lg1/j;->d:Lg1/h;

    invoke-static {v9, v2, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v8, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    const/16 v28, 0xb

    invoke-static/range {v28 .. v28}, LO3/D;->b(I)J

    move-result-wide v29

    sget-wide v31, LO0/u;->c:J

    sget-object v2, LH0/n;->a:LH0/n;

    const/16 v3, 0xf

    int-to-float v3, v3

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0xc

    move-object/from16 v16, v2

    move/from16 v17, v3

    move/from16 v18, v3

    invoke-static/range {v16 .. v21}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v16

    move/from16 v33, v3

    move-object/from16 v3, v16

    const/16 v22, 0x0

    const/16 v24, 0xdb0

    iget-object v5, v0, LV2/l;->b:Ljava/lang/String;

    move-object/from16 v34, v2

    move-object v2, v5

    const/4 v5, 0x0

    move-object/from16 v35, v8

    move-object v8, v5

    move-object/from16 v36, v9

    move-object v9, v5

    move-object/from16 v37, v10

    move-object v10, v5

    const-wide/16 v16, 0x0

    move-object v5, v11

    move-object/from16 v38, v12

    move-wide/from16 v11, v16

    const/16 v16, 0x0

    move-object/from16 v39, v13

    move-object/from16 v13, v16

    move-object/from16 v40, v14

    move-object/from16 v14, v16

    const-wide/16 v16, 0x0

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v25, 0xd80

    const v26, 0x1cff0

    move-object/from16 v41, v4

    move-object/from16 v42, v5

    move-wide/from16 v4, v31

    move-wide/from16 v6, v29

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual/range {p0 .. p0}, LV2/l;->a()Z

    move-result v2

    sget-object v6, LH0/c;->O:LH0/h;

    if-eqz v2, :cond_e

    const v2, -0x447cc1b

    move-object/from16 v7, p2

    invoke-virtual {v7, v2}, Lv0/r;->Z(I)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "+"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v0, LV2/l;->c:I

    const-string v4, " Xp"

    invoke-static {v2, v3, v4}, Lq/q;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static/range {v28 .. v28}, LO3/D;->b(I)J

    move-result-wide v27

    sget-wide v4, LO2/a;->g:J

    move-object/from16 v14, v34

    move-object/from16 v15, v35

    invoke-virtual {v15, v14, v6}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v16

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x6

    move/from16 v17, v33

    move/from16 v20, v33

    invoke-static/range {v16 .. v21}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v3

    const/16 v22, 0x0

    const/16 v24, 0xd80

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v25, 0x0

    const v26, 0x1fff0

    move-wide/from16 v6, v27

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v7, p2

    const/4 v4, 0x0

    invoke-virtual {v7, v4}, Lv0/r;->p(Z)V

    move-object v9, v7

    const/4 v2, 0x1

    goto/16 :goto_c

    :cond_e
    move-object/from16 v7, p2

    move-object/from16 v14, v34

    move-object/from16 v15, v35

    const/4 v4, 0x0

    const v2, -0x443a699

    invoke-virtual {v7, v2}, Lv0/r;->Z(I)V

    invoke-static/range {p0 .. p0}, LV2/H;->e(LV2/l;)I

    move-result v2

    invoke-static/range {p0 .. p0}, LV2/H;->f(LV2/l;)I

    move-result v3

    invoke-static/range {p0 .. p0}, LV2/H;->g(LV2/l;)Ljava/lang/String;

    move-result-object v5

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static/range {v28 .. v28}, LO3/D;->b(I)J

    move-result-wide v28

    sget-wide v11, LO2/a;->j:J

    invoke-virtual {v15, v14, v6}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v16

    const/16 v3, 0x16

    int-to-float v3, v3

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x6

    move/from16 v17, v33

    move/from16 v20, v3

    invoke-static/range {v16 .. v21}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v3

    const/16 v22, 0x0

    const/16 v24, 0xd80

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v16, 0x0

    move-wide/from16 v30, v11

    move-wide/from16 v11, v16

    const/4 v13, 0x0

    const/4 v5, 0x0

    move-object/from16 v43, v14

    move-object v14, v5

    move-object v5, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v25, 0xd80

    const v26, 0x1cff0

    move-object/from16 v44, v5

    move-wide/from16 v4, v30

    move-object/from16 v45, v6

    move-wide/from16 v6, v28

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v3, v43

    move-object/from16 v2, v44

    move-object/from16 v4, v45

    invoke-virtual {v2, v3, v4}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v16

    const/16 v2, 0xc

    int-to-float v2, v2

    const/16 v21, 0x2

    const/16 v18, 0x0

    move/from16 v17, v33

    move/from16 v19, v33

    move/from16 v20, v2

    invoke-static/range {v16 .. v21}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v2, v4}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    const/4 v4, 0x3

    int-to-float v4, v4

    invoke-static {v2, v4}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    sget-object v5, Le0/g;->a:Le0/f;

    invoke-static {v2, v5}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    const v6, 0x3eb33333    # 0.35f

    move-wide/from16 v7, v30

    invoke-static {v7, v8, v6}, LO0/u;->b(JF)J

    move-result-wide v6

    move-object/from16 v8, v40

    invoke-static {v2, v6, v7, v8}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    move-object/from16 v7, v41

    const/4 v6, 0x0

    invoke-static {v7, v6}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v7

    move-object/from16 v9, p2

    iget-wide v10, v9, Lv0/r;->T:J

    invoke-static {v10, v11}, Ljava/lang/Long;->hashCode(J)I

    move-result v10

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v11

    invoke-static {v2, v9}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v12, v9, Lv0/r;->S:Z

    if-eqz v12, :cond_f

    move-object/from16 v12, v39

    invoke-virtual {v9, v12}, Lv0/r;->k(LK4/a;)V

    :goto_7
    move-object/from16 v12, v42

    goto :goto_8

    :cond_f
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    goto :goto_7

    :goto_8
    invoke-static {v12, v7, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v7, v38

    invoke-static {v7, v11, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v7, v9, Lv0/r;->S:Z

    if-nez v7, :cond_10

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v7, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_11

    :cond_10
    move-object/from16 v7, v37

    goto :goto_a

    :cond_11
    :goto_9
    move-object/from16 v7, v36

    goto :goto_b

    :goto_a
    invoke-static {v10, v9, v10, v7}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_9

    :goto_b
    invoke-static {v7, v2, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-interface/range {v27 .. v27}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-static {v3, v2}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    invoke-static {v2, v4}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    invoke-static {v2, v5}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    sget-wide v3, LO2/a;->g:J

    invoke-static {v2, v3, v4, v8}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    invoke-static {v2, v9, v6}, LY/l;->a(LH0/q;Lv0/r;I)V

    const/4 v2, 0x1

    invoke-virtual {v9, v2}, Lv0/r;->p(Z)V

    invoke-virtual {v9, v6}, Lv0/r;->p(Z)V

    :goto_c
    invoke-virtual {v9, v2}, Lv0/r;->p(Z)V

    goto :goto_d

    :cond_12
    move-object v9, v6

    invoke-virtual/range {p2 .. p2}, Lv0/r;->U()V

    :goto_d
    invoke-virtual/range {p2 .. p2}, Lv0/r;->t()Lv0/p0;

    move-result-object v2

    if-eqz v2, :cond_13

    new-instance v3, LD0/e;

    const/4 v4, 0x7

    move/from16 v5, p3

    invoke-direct {v3, v0, v1, v5, v4}, LD0/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v3, v2, Lv0/p0;->d:LK4/e;

    :cond_13
    return-void
.end method

.method public static final b(LV2/A;LK4/a;Lv0/r;I)V
    .locals 11

    const-string v0, "state"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onClose"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, -0x5d886eb5

    invoke-virtual {p2, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p3, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p2, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p3

    goto :goto_1

    :cond_1
    move v0, p3

    :goto_1
    and-int/lit8 v1, p3, 0x30

    const/16 v2, 0x20

    if-nez v1, :cond_3

    invoke-virtual {p2, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    move v1, v2

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit8 v1, v0, 0x13

    const/4 v3, 0x1

    const/16 v4, 0x12

    const/4 v5, 0x0

    if-eq v1, v4, :cond_4

    move v1, v3

    goto :goto_3

    :cond_4
    move v1, v5

    :goto_3
    and-int/lit8 v4, v0, 0x1

    invoke-virtual {p2, v4, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v4, Lv0/n;->a:Lv0/U;

    if-ne v1, v4, :cond_5

    invoke-static {p2}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v1

    invoke-virtual {p2, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v1, LU4/w;

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v4, :cond_6

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6}, LR/d;->a(F)LR/c;

    move-result-object v6

    invoke-virtual {p2, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast v6, LR/c;

    sget-object v7, Lx4/n;->a:Lx4/n;

    invoke-virtual {p2, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v8, :cond_7

    if-ne v9, v4, :cond_8

    :cond_7
    new-instance v9, LV2/u;

    const/4 v8, 0x0

    invoke-direct {v9, v6, v8}, LV2/u;-><init>(LR/c;LB4/d;)V

    invoke-virtual {p2, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    check-cast v9, LK4/e;

    invoke-static {v9, v7, p2}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v8, LH0/n;->a:LH0/n;

    invoke-virtual {p2, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v9

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-nez v9, :cond_9

    if-ne v10, v4, :cond_a

    :cond_9
    new-instance v10, LL2/s;

    const/4 v9, 0x7

    invoke-direct {v10, v6, v9}, LL2/s;-><init>(LR/c;I)V

    invoke-virtual {p2, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    check-cast v10, LK4/c;

    invoke-static {v8, v10}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v8

    invoke-virtual {p2, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v9

    invoke-virtual {p2, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    or-int/2addr v9, v10

    and-int/lit8 v0, v0, 0x70

    if-ne v0, v2, :cond_b

    goto :goto_4

    :cond_b
    move v3, v5

    :goto_4
    or-int v0, v9, v3

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v0, :cond_c

    if-ne v2, v4, :cond_d

    :cond_c
    new-instance v2, LV2/e;

    const/4 v0, 0x1

    invoke-direct {v2, v1, v6, p1, v0}, LV2/e;-><init>(LU4/w;LR/c;LK4/a;I)V

    invoke-virtual {p2, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_d
    check-cast v2, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v8, v7, v2}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v0

    new-instance v2, LR2/z;

    invoke-direct {v2, p0, v1, v6, p1}, LR2/z;-><init>(LV2/A;LU4/w;LR/c;LK4/a;)V

    const v1, 0x62f1a71f

    invoke-static {v1, v2, p2}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v1

    const/16 v2, 0x30

    invoke-static {v0, v1, p2, v2, v5}, LL2/e;->a(LH0/q;LD0/g;Lv0/r;II)V

    goto :goto_5

    :cond_e
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_5
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_f

    new-instance v0, LV2/r;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p3, v1}, LV2/r;-><init>(LV2/A;LK4/a;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_f
    return-void
.end method
