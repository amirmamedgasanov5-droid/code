.class public abstract LI2/n;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J

.field public static final b:J

.field public static final c:J

.field public static final synthetic d:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0xff3b82f6L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LI2/n;->a:J

    const-wide v0, 0xffff9f0aL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LI2/n;->b:J

    const-wide v0, 0xffff3b6bL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LI2/n;->c:J

    return-void
.end method

.method public static final a(Ljava/lang/String;LK4/a;Lv0/r;I)V
    .locals 29

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    const v0, 0x3a84e46

    invoke-virtual {v2, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v3, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v2, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v3

    goto :goto_1

    :cond_1
    move v0, v3

    :goto_1
    and-int/lit8 v1, v3, 0x30

    if-nez v1, :cond_3

    invoke-virtual {v2, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit8 v1, v0, 0x13

    const/16 v6, 0x12

    const/4 v15, 0x1

    const/4 v7, 0x0

    if-eq v1, v6, :cond_4

    move v1, v15

    goto :goto_3

    :cond_4
    move v1, v7

    :goto_3
    and-int/lit8 v6, v0, 0x1

    invoke-virtual {v2, v6, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_8

    sget-object v1, LH0/n;->a:LH0/n;

    const/4 v6, 0x3

    const/4 v8, 0x0

    invoke-static {v1, v7, v8, v5, v6}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v1

    invoke-static {}, Le0/g;->a()Le0/f;

    move-result-object v6

    invoke-static {v1, v6}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v1

    const-wide v8, 0xff3a3a3cL

    invoke-static {v8, v9}, LO0/q;->d(J)J

    move-result-wide v8

    sget-object v6, LO0/q;->a:LO0/L;

    invoke-static {v1, v8, v9, v6}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    const/16 v6, 0xe

    int-to-float v8, v6

    const/16 v9, 0x8

    int-to-float v9, v9

    invoke-static {v1, v8, v9}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v1

    sget-object v8, LH0/c;->I:LH0/h;

    invoke-static {v8, v7}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v7

    iget-wide v8, v2, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v1, v2}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    sget-object v10, Lg1/k;->f:Lg1/j;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v10, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v11, v2, Lv0/r;->S:Z

    if-eqz v11, :cond_5

    invoke-virtual {v2, v10}, Lv0/r;->k(LK4/a;)V

    goto :goto_4

    :cond_5
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_4
    sget-object v10, Lg1/j;->f:Lg1/h;

    invoke-static {v10, v7, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->e:Lg1/h;

    invoke-static {v7, v9, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->g:Lg1/h;

    iget-boolean v9, v2, Lv0/r;->S:Z

    if-nez v9, :cond_6

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_7

    :cond_6
    invoke-static {v8, v2, v8, v7}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_7
    sget-object v7, Lg1/j;->d:Lg1/h;

    invoke-static {v7, v1, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/16 v1, 0xc

    invoke-static {v1}, LO3/D;->b(I)J

    move-result-wide v25

    sget-wide v27, LO0/u;->c:J

    and-int/2addr v0, v6

    or-int/lit16 v0, v0, 0xd80

    move/from16 v22, v0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/4 v1, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v0, 0x0

    move v15, v0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v23, 0x0

    const v24, 0x1fff2

    move-object/from16 v0, p0

    move-wide/from16 v2, v27

    move-wide/from16 v4, v25

    move-object/from16 v21, p2

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v0, p2

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    goto :goto_5

    :cond_8
    move-object v0, v2

    invoke-virtual/range {p2 .. p2}, Lv0/r;->U()V

    :goto_5
    invoke-virtual/range {p2 .. p2}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_9

    new-instance v1, LI2/g;

    const/4 v2, 0x0

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move/from16 v5, p3

    invoke-direct {v1, v3, v4, v5, v2}, LI2/g;-><init>(Ljava/lang/String;LK4/a;II)V

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_9
    return-void
.end method

.method public static final b(ILv0/r;)V
    .locals 45

    move/from16 v0, p0

    move-object/from16 v8, p1

    const v1, -0x550d91d

    invoke-virtual {v8, v1}, Lv0/r;->b0(I)Lv0/r;

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v0, :cond_0

    move v1, v6

    goto :goto_0

    :cond_0
    move v1, v5

    :goto_0
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {v8, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_31

    sget-object v1, LI2/a;->a:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual/range {p1 .. p1}, Lv0/r;->t()Lv0/p0;

    move-result-object v1

    if-eqz v1, :cond_1

    new-instance v2, LI2/d;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3}, LI2/d;-><init>(II)V

    iput-object v2, v1, Lv0/p0;->d:LK4/e;

    :cond_1
    return-void

    :cond_2
    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-ne v1, v3, :cond_3

    new-instance v1, LB2/a;

    const/4 v2, 0x6

    invoke-direct {v1, v2}, LB2/a;-><init>(I)V

    invoke-virtual {v8, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    check-cast v1, LK4/a;

    const/16 v4, 0x30

    invoke-static {v5, v1, v8, v4, v6}, LO3/w4;->a(ZLK4/a;Lv0/r;II)V

    sget-object v1, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->f:Lv0/U0;

    invoke-virtual {v8, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Landroid/view/View;

    sget-object v1, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v8, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LD1/c;

    invoke-interface {v1}, LD1/c;->j()F

    move-result v1

    invoke-static {v5, v8, v5, v6}, Lr1/D;->j(ILv0/r;II)Lr1/L;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    const/4 v9, 0x0

    if-ne v7, v3, :cond_4

    invoke-static {v9}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v7

    invoke-virtual {v8, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    check-cast v7, Lv0/Y;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v3, :cond_5

    invoke-static {v9}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v11

    invoke-virtual {v8, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    move-object v15, v11

    check-cast v15, Lv0/Y;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v3, :cond_6

    new-instance v9, LN0/b;

    const-wide/16 v11, 0x0

    invoke-direct {v9, v11, v12}, LN0/b;-><init>(J)V

    invoke-static {v9}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v9

    invoke-virtual {v8, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    move-object v14, v9

    check-cast v14, Lv0/Y;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v3, :cond_7

    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v9}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v9

    invoke-virtual {v8, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    move-object v13, v9

    check-cast v13, Lv0/Y;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v3, :cond_8

    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v9}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v9

    invoke-virtual {v8, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    move-object v12, v9

    check-cast v12, Lv0/Y;

    sget-object v11, LH0/n;->a:LH0/n;

    sget-object v9, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    const-string v4, "admin-overlay"

    invoke-static {v9, v4}, Landroidx/compose/ui/platform/a;->a(LH0/q;Ljava/lang/String;)LH0/q;

    move-result-object v4

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v3, :cond_9

    new-instance v6, LI2/h;

    const/4 v5, 0x0

    invoke-direct {v6, v14, v5}, LI2/h;-><init>(Lv0/Y;I)V

    invoke-virtual {v8, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v6, LK4/c;

    invoke-static {v4, v6}, Landroidx/compose/ui/layout/a;->c(LH0/q;LK4/c;)LH0/q;

    move-result-object v4

    sget-object v5, LH0/c;->I:LH0/h;

    const/4 v6, 0x0

    invoke-static {v5, v6}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v5

    move v6, v1

    iget-wide v0, v8, Lv0/r;->T:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v1

    invoke-static {v4, v8}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    sget-object v16, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v16, v2

    sget-object v2, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    move-object/from16 v17, v9

    iget-boolean v9, v8, Lv0/r;->S:Z

    if-eqz v9, :cond_a

    invoke-virtual {v8, v2}, Lv0/r;->k(LK4/a;)V

    goto :goto_1

    :cond_a
    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    :goto_1
    sget-object v9, Lg1/j;->f:Lg1/h;

    invoke-static {v9, v5, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->e:Lg1/h;

    invoke-static {v5, v1, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->g:Lg1/h;

    move-object/from16 v18, v9

    iget-boolean v9, v8, Lv0/r;->S:Z

    if-nez v9, :cond_b

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    move-object/from16 v19, v11

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v9, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_c

    goto :goto_2

    :cond_b
    move-object/from16 v19, v11

    :goto_2
    invoke-static {v0, v8, v0, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_c
    sget-object v0, Lg1/j;->d:Lg1/h;

    invoke-static {v0, v4, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    const v9, 0x36fed111

    invoke-virtual {v8, v9}, Lv0/r;->Z(I)V

    invoke-interface {v12}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    move-object/from16 v27, v0

    if-eqz v9, :cond_11

    const v9, 0x36fda7e6

    invoke-virtual {v8, v9}, Lv0/r;->Z(I)V

    sget-object v9, Lx4/n;->a:Lx4/n;

    invoke-virtual {v8, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v20

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v20, :cond_e

    if-ne v11, v3, :cond_d

    goto :goto_3

    :cond_d
    move-object/from16 v28, v5

    move-object v5, v9

    move-object/from16 v29, v12

    move-object/from16 v30, v13

    move-object/from16 v23, v14

    move-object/from16 v0, v17

    move-object/from16 v17, v1

    move-object/from16 v1, v19

    move-object/from16 v19, v2

    goto :goto_4

    :cond_e
    :goto_3
    new-instance v11, LI2/l;

    const/16 v20, 0x0

    move-object/from16 v28, v5

    move-object v5, v9

    move-object/from16 v0, v17

    move-object/from16 v17, v1

    move-object/from16 v1, v18

    move-object v9, v11

    move-object/from16 v1, v19

    move-object/from16 v19, v2

    move-object v2, v11

    move-object v11, v14

    move-object/from16 v29, v12

    move-object v12, v7

    move-object/from16 v30, v13

    move-object v13, v15

    move-object/from16 v23, v14

    move/from16 v14, v20

    invoke-direct/range {v9 .. v14}, LI2/l;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Lv0/Y;I)V

    invoke-virtual {v8, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v11, v2

    :goto_4
    check-cast v11, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v0, v5, v11}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v2

    const/4 v5, 0x0

    invoke-static {v2, v8, v5}, LY/l;->a(LH0/q;Lv0/r;I)V

    invoke-virtual {v8, v6}, Lv0/r;->c(F)Z

    move-result v2

    move-object/from16 v5, v16

    invoke-virtual {v8, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v2, v9

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v2, :cond_10

    if-ne v9, v3, :cond_f

    goto :goto_5

    :cond_f
    move-object v5, v15

    goto :goto_6

    :cond_10
    :goto_5
    new-instance v9, LI2/i;

    move-object v11, v9

    move v12, v6

    move-object v13, v5

    move-object v14, v7

    move-object v5, v15

    move-object/from16 v15, v23

    move-object/from16 v16, v5

    invoke-direct/range {v11 .. v16}, LI2/i;-><init>(FLr1/L;Lv0/Y;Lv0/Y;Lv0/Y;)V

    invoke-virtual {v8, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_6
    check-cast v9, LK4/c;

    const/4 v2, 0x6

    invoke-static {v2, v0, v9, v8}, LO3/I3;->a(ILH0/q;LK4/c;Lv0/r;)V

    const/4 v0, 0x0

    :goto_7
    invoke-virtual {v8, v0}, Lv0/r;->p(Z)V

    goto :goto_8

    :cond_11
    move-object/from16 v17, v1

    move-object/from16 v28, v5

    move-object/from16 v29, v12

    move-object/from16 v30, v13

    move-object v5, v15

    move-object/from16 v1, v19

    const/4 v0, 0x0

    move-object/from16 v19, v2

    const v2, 0x36bb3c85

    invoke-virtual {v8, v2}, Lv0/r;->Z(I)V

    goto :goto_7

    :goto_8
    invoke-interface/range {v29 .. v29}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    sget-object v6, LH0/c;->R:LH0/g;

    sget-object v2, LO0/q;->a:LO0/L;

    const-string v14, "off"

    const-wide v9, 0xe61c1c1eL

    const/16 v15, 0xc

    const/16 v13, 0x36

    if-nez v0, :cond_19

    const v0, 0x370dde82

    invoke-virtual {v8, v0}, Lv0/r;->Z(I)V

    invoke-interface/range {v30 .. v30}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_12

    sget-object v0, LH0/c;->K:LH0/h;

    goto :goto_9

    :cond_12
    sget-object v0, LH0/c;->Q:LH0/h;

    :goto_9
    invoke-virtual {v4, v1, v0}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v0

    invoke-interface/range {v30 .. v30}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_13

    invoke-static {v1}, LY/c;->m(LH0/q;)LH0/q;

    move-result-object v1

    goto :goto_a

    :cond_13
    invoke-static {v1}, LY/c;->l(LH0/q;)LH0/q;

    move-result-object v1

    :goto_a
    invoke-interface {v0, v1}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    int-to-float v1, v15

    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/b;->h(LH0/q;F)LH0/q;

    move-result-object v0

    invoke-static {}, Le0/g;->a()Le0/f;

    move-result-object v1

    invoke-static {v0, v1}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v0

    invoke-static {v9, v10}, LO0/q;->d(J)J

    move-result-wide v9

    invoke-static {v0, v9, v10, v2}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v0

    const/4 v1, 0x6

    int-to-float v2, v1

    invoke-static {v0, v2}, Landroidx/compose/foundation/layout/b;->h(LH0/q;F)LH0/q;

    move-result-object v0

    invoke-static {v2}, LY/i;->g(F)LY/g;

    move-result-object v2

    invoke-static {v2, v6, v8, v1}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v1

    iget-wide v9, v8, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v0, v8}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    iget-boolean v6, v8, Lv0/r;->S:Z

    if-eqz v6, :cond_14

    move-object/from16 v11, v19

    invoke-virtual {v8, v11}, Lv0/r;->k(LK4/a;)V

    :goto_b
    move-object/from16 v12, v18

    goto :goto_c

    :cond_14
    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    goto :goto_b

    :goto_c
    invoke-static {v12, v1, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v1, v28

    invoke-static {v1, v4, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v1, v8, Lv0/r;->S:Z

    if-nez v1, :cond_15

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16

    :cond_15
    move-object/from16 v1, v17

    goto :goto_e

    :cond_16
    :goto_d
    move-object/from16 v1, v27

    goto :goto_f

    :goto_e
    invoke-static {v2, v8, v2, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_d

    :goto_f
    invoke-static {v1, v0, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_17

    new-instance v0, LI2/j;

    const/4 v1, 0x0

    move-object/from16 v2, v29

    invoke-direct {v0, v7, v5, v2, v1}, LI2/j;-><init>(Lv0/Y;Lv0/Y;Lv0/Y;I)V

    invoke-virtual {v8, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_17
    check-cast v0, LK4/a;

    const-string v1, "measure"

    invoke-static {v1, v0, v8, v13}, LI2/n;->a(Ljava/lang/String;LK4/a;Lv0/r;I)V

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_18

    new-instance v0, LB2/a;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, LB2/a;-><init>(I)V

    invoke-virtual {v8, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_18
    check-cast v0, LK4/a;

    invoke-static {v14, v0, v8, v13}, LI2/n;->a(Ljava/lang/String;LK4/a;Lv0/r;I)V

    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Lv0/r;->p(Z)V

    const/4 v1, 0x0

    invoke-virtual {v8, v1}, Lv0/r;->p(Z)V

    invoke-virtual {v8, v1}, Lv0/r;->p(Z)V

    move v7, v0

    move-object v2, v8

    goto/16 :goto_20

    :cond_19
    move-object/from16 v16, v14

    move-object/from16 v13, v17

    move-object/from16 v12, v18

    move-object/from16 v11, v19

    move-object/from16 v14, v28

    move-object/from16 v31, v29

    const/4 v0, 0x0

    const v9, 0x36bb3c85

    move-object/from16 v18, v7

    move-object/from16 v7, v27

    invoke-virtual {v8, v9}, Lv0/r;->Z(I)V

    invoke-virtual {v8, v0}, Lv0/r;->p(Z)V

    invoke-interface/range {v30 .. v30}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-eqz v9, :cond_1a

    sget-object v9, LH0/c;->J:LH0/h;

    goto :goto_10

    :cond_1a
    sget-object v9, LH0/c;->P:LH0/h;

    :goto_10
    invoke-virtual {v4, v1, v9}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v4

    invoke-interface/range {v30 .. v30}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-eqz v9, :cond_1b

    invoke-static {v1}, LY/c;->m(LH0/q;)LH0/q;

    move-result-object v9

    goto :goto_11

    :cond_1b
    invoke-static {v1}, LY/c;->l(LH0/q;)LH0/q;

    move-result-object v9

    :goto_11
    invoke-interface {v4, v9}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v4

    int-to-float v9, v15

    invoke-static {v4, v9}, Landroidx/compose/foundation/layout/b;->h(LH0/q;F)LH0/q;

    move-result-object v4

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v4, v9}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v4

    const/16 v9, 0x12

    int-to-float v9, v9

    invoke-static {v9}, Le0/g;->b(F)Le0/f;

    move-result-object v9

    invoke-static {v4, v9}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v4

    const-wide v9, 0xe61c1c1eL

    invoke-static {v9, v10}, LO0/q;->d(J)J

    move-result-wide v9

    invoke-static {v4, v9, v10, v2}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    const/16 v4, 0xe

    int-to-float v9, v4

    invoke-static {v2, v9}, Landroidx/compose/foundation/layout/b;->h(LH0/q;F)LH0/q;

    move-result-object v2

    const/4 v9, 0x6

    int-to-float v10, v9

    invoke-static {v10}, LY/i;->g(F)LY/g;

    move-result-object v10

    sget-object v0, LH0/c;->U:LH0/f;

    invoke-static {v10, v0, v8, v9}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v0

    iget-wide v9, v8, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v9

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v10

    invoke-static {v2, v8}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    iget-boolean v15, v8, Lv0/r;->S:Z

    if-eqz v15, :cond_1c

    invoke-virtual {v8, v11}, Lv0/r;->k(LK4/a;)V

    goto :goto_12

    :cond_1c
    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    :goto_12
    invoke-static {v12, v0, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v14, v10, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v0, v8, Lv0/r;->S:Z

    if-nez v0, :cond_1d

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v0, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    :cond_1d
    invoke-static {v9, v8, v9, v13}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_1e
    invoke-static {v7, v2, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v4}, LO3/D;->b(I)J

    move-result-wide v28

    sget-object v0, Lv1/y;->O:Lv1/y;

    sget-wide v32, LO0/u;->c:J

    const/16 v21, 0x0

    const v23, 0x30d86

    const-string v2, "spacing inspector"

    move-object v4, v1

    move-object v15, v12

    move-object v1, v2

    const/4 v2, 0x0

    move-object v12, v11

    const/4 v9, 0x0

    move-object v11, v7

    move-object/from16 v10, v18

    move-object v7, v9

    const-wide/16 v24, 0x0

    move-object/from16 v27, v10

    move-object/from16 v34, v11

    move-wide/from16 v10, v24

    const/16 v18, 0x0

    move-object/from16 v35, v12

    move-object/from16 v12, v18

    move-object/from16 v36, v13

    move-object/from16 v13, v18

    const-wide/16 v17, 0x0

    move-object/from16 v38, v14

    move-object/from16 v37, v15

    move-object/from16 v39, v16

    const/16 v40, 0xc

    move-wide/from16 v14, v17

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v24, 0x0

    const v25, 0x1ffd2

    move-object/from16 v41, v3

    move-object/from16 v42, v4

    move-wide/from16 v3, v32

    move-object/from16 v26, v5

    move-object/from16 v44, v6

    move-object/from16 v43, v38

    move-wide/from16 v5, v28

    move-object v8, v0

    move-object/from16 v22, p1

    invoke-static/range {v1 .. v25}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-interface/range {v27 .. v27}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LI2/b;

    if-eqz v0, :cond_20

    iget-object v1, v0, LI2/b;->a:Ljava/lang/Object;

    iget v0, v0, LI2/b;->b:I

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LI2/c;

    if-eqz v0, :cond_20

    iget-object v0, v0, LI2/c;->b:Ljava/lang/String;

    const-string v1, "A: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1f

    goto :goto_14

    :cond_1f
    :goto_13
    move-object v1, v0

    goto :goto_15

    :cond_20
    :goto_14
    const-string v0, "tap an element"

    goto :goto_13

    :goto_15
    invoke-static/range {v40 .. v40}, LO3/D;->b(I)J

    move-result-wide v5

    const/16 v21, 0x0

    const/16 v23, 0xd80

    const/4 v2, 0x0

    sget-wide v3, LI2/n;->a:J

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x1

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v24, 0xc00

    const v25, 0x1dff2

    move-object/from16 v22, p1

    invoke-static/range {v1 .. v25}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-interface/range {v26 .. v26}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LI2/b;

    if-eqz v0, :cond_22

    iget-object v1, v0, LI2/b;->a:Ljava/lang/Object;

    iget v0, v0, LI2/b;->b:I

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LI2/c;

    if-eqz v0, :cond_22

    iget-object v0, v0, LI2/c;->b:Ljava/lang/String;

    const-string v1, "B: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_21

    goto :goto_17

    :cond_21
    :goto_16
    move-object v1, v0

    goto :goto_18

    :cond_22
    :goto_17
    invoke-interface/range {v27 .. v27}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LI2/b;

    if-eqz v0, :cond_23

    const-string v0, "tap a second element"

    goto :goto_16

    :cond_23
    const-string v0, " "

    goto :goto_16

    :goto_18
    invoke-static/range {v40 .. v40}, LO3/D;->b(I)J

    move-result-wide v5

    const/16 v21, 0x0

    const/16 v23, 0xd80

    const/4 v2, 0x0

    sget-wide v3, LI2/n;->b:J

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x1

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v24, 0xc00

    const v25, 0x1dff2

    move-object/from16 v22, p1

    invoke-static/range {v1 .. v25}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/16 v0, 0xa

    int-to-float v0, v0

    invoke-static {v0}, LY/i;->g(F)LY/g;

    move-result-object v1

    move-object/from16 v2, p1

    move-object/from16 v4, v44

    const/4 v3, 0x6

    invoke-static {v1, v4, v2, v3}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v1

    iget-wide v5, v2, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    move-object/from16 v6, v42

    invoke-static {v6, v2}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v7

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    iget-boolean v8, v2, Lv0/r;->S:Z

    if-eqz v8, :cond_24

    move-object/from16 v8, v35

    invoke-virtual {v2, v8}, Lv0/r;->k(LK4/a;)V

    :goto_19
    move-object/from16 v9, v37

    goto :goto_1a

    :cond_24
    move-object/from16 v8, v35

    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    goto :goto_19

    :goto_1a
    invoke-static {v9, v1, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v1, v43

    invoke-static {v1, v5, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v5, v2, Lv0/r;->S:Z

    if-nez v5, :cond_25

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v5, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_26

    :cond_25
    move-object/from16 v5, v36

    goto :goto_1b

    :cond_26
    move-object/from16 v3, v34

    move-object/from16 v5, v36

    goto :goto_1c

    :goto_1b
    invoke-static {v3, v2, v3, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    move-object/from16 v3, v34

    :goto_1c
    invoke-static {v3, v7, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    move-object/from16 v10, v41

    if-ne v7, v10, :cond_27

    new-instance v7, LI2/e;

    const/4 v11, 0x2

    move-object/from16 v13, v26

    move-object/from16 v12, v27

    invoke-direct {v7, v13, v12, v11}, LI2/e;-><init>(Lv0/Y;Lv0/Y;I)V

    invoke-virtual {v2, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_1d

    :cond_27
    move-object/from16 v13, v26

    move-object/from16 v12, v27

    :goto_1d
    check-cast v7, LK4/a;

    const-string v11, "group"

    const/16 v14, 0x36

    invoke-static {v11, v7, v2, v14}, LI2/n;->a(Ljava/lang/String;LK4/a;Lv0/r;I)V

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v10, :cond_28

    new-instance v7, LI2/e;

    const/4 v11, 0x0

    invoke-direct {v7, v13, v12, v11}, LI2/e;-><init>(Lv0/Y;Lv0/Y;I)V

    invoke-virtual {v2, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_28
    check-cast v7, LK4/a;

    const-string v11, "inside"

    invoke-static {v11, v7, v2, v14}, LI2/n;->a(Ljava/lang/String;LK4/a;Lv0/r;I)V

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v10, :cond_29

    new-instance v7, LI2/e;

    const/4 v11, 0x1

    invoke-direct {v7, v12, v13, v11}, LI2/e;-><init>(Lv0/Y;Lv0/Y;I)V

    invoke-virtual {v2, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_29
    check-cast v7, LK4/a;

    const-string v11, "reset"

    invoke-static {v11, v7, v2, v14}, LI2/n;->a(Ljava/lang/String;LK4/a;Lv0/r;I)V

    const/4 v7, 0x1

    invoke-virtual {v2, v7}, Lv0/r;->p(Z)V

    invoke-static {v0}, LY/i;->g(F)LY/g;

    move-result-object v0

    const/4 v11, 0x6

    invoke-static {v0, v4, v2, v11}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v0

    iget-wide v11, v2, Lv0/r;->T:J

    invoke-static {v11, v12}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v11

    invoke-static {v6, v2}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v6

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    iget-boolean v12, v2, Lv0/r;->S:Z

    if-eqz v12, :cond_2a

    invoke-virtual {v2, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_1e

    :cond_2a
    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    :goto_1e
    invoke-static {v9, v0, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v1, v11, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v0, v2, Lv0/r;->S:Z

    if-nez v0, :cond_2b

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2c

    :cond_2b
    invoke-static {v4, v2, v4, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_2c
    invoke-static {v3, v6, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v10, :cond_2d

    new-instance v0, LI2/f;

    const/4 v1, 0x0

    move-object/from16 v9, v31

    invoke-direct {v0, v9, v1}, LI2/f;-><init>(Lv0/Y;I)V

    invoke-virtual {v2, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2d
    check-cast v0, LK4/a;

    const-string v1, "use app"

    invoke-static {v1, v0, v2, v14}, LI2/n;->a(Ljava/lang/String;LK4/a;Lv0/r;I)V

    invoke-interface/range {v30 .. v30}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2e

    const-string v0, "panel down"

    goto :goto_1f

    :cond_2e
    const-string v0, "panel up"

    :goto_1f
    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v10, :cond_2f

    new-instance v1, LI2/f;

    const/4 v3, 0x1

    move-object/from16 v9, v30

    invoke-direct {v1, v9, v3}, LI2/f;-><init>(Lv0/Y;I)V

    invoke-virtual {v2, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2f
    check-cast v1, LK4/a;

    const/16 v3, 0x30

    invoke-static {v0, v1, v2, v3}, LI2/n;->a(Ljava/lang/String;LK4/a;Lv0/r;I)V

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v10, :cond_30

    new-instance v0, LB2/a;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, LB2/a;-><init>(I)V

    invoke-virtual {v2, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_30
    check-cast v0, LK4/a;

    move-object/from16 v1, v39

    invoke-static {v1, v0, v2, v14}, LI2/n;->a(Ljava/lang/String;LK4/a;Lv0/r;I)V

    invoke-virtual {v2, v7}, Lv0/r;->p(Z)V

    invoke-virtual {v2, v7}, Lv0/r;->p(Z)V

    const/4 v0, 0x0

    invoke-virtual {v2, v0}, Lv0/r;->p(Z)V

    :goto_20
    invoke-virtual {v2, v7}, Lv0/r;->p(Z)V

    goto :goto_21

    :cond_31
    move-object v2, v8

    invoke-virtual/range {p1 .. p1}, Lv0/r;->U()V

    :goto_21
    invoke-virtual/range {p1 .. p1}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_32

    new-instance v1, LI2/d;

    const/4 v2, 0x1

    move/from16 v3, p0

    invoke-direct {v1, v3, v2}, LI2/d;-><init>(II)V

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_32
    return-void
.end method

.method public static final c(LQ0/d;Lr1/L;Ljava/lang/String;JJZ)V
    .locals 28

    move-object/from16 v11, p0

    sget-wide v13, LO0/u;->c:J

    const/16 v0, 0xb

    invoke-static {v0}, LO3/D;->b(I)J

    move-result-wide v15

    sget-object v18, Lv1/n;->K:Lv1/A;

    sget-object v17, Lv1/y;->O:Lv1/y;

    new-instance v0, Lr1/N;

    const/16 v25, 0x0

    const/16 v26, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-wide/16 v23, 0x0

    const v27, 0xffffd8

    move-object v12, v0

    invoke-direct/range {v12 .. v27}, Lr1/N;-><init>(JJLv1/y;Lv1/n;JLC1/l;IJLr1/w;LC1/i;I)V

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-static {v1, v2, v0}, Lr1/L;->a(Lr1/L;Ljava/lang/String;Lr1/N;)Lr1/J;

    move-result-object v12

    const/4 v0, 0x5

    int-to-float v0, v0

    invoke-interface {v11, v0}, LD1/c;->o0(F)F

    move-result v13

    const/4 v0, 0x2

    int-to-float v0, v0

    invoke-interface {v11, v0}, LD1/c;->o0(F)F

    move-result v14

    iget-wide v1, v12, Lr1/J;->c:J

    const/16 v15, 0x20

    shr-long v3, v1, v15

    long-to-int v3, v3

    int-to-float v3, v3

    mul-float v4, v13, v0

    add-float/2addr v4, v3

    const-wide v16, 0xffffffffL

    and-long v1, v1, v16

    long-to-int v1, v1

    int-to-float v1, v1

    mul-float v2, v14, v0

    add-float/2addr v2, v1

    const/high16 v1, 0x40000000    # 2.0f

    if-eqz p7, :cond_0

    shr-long v5, p3, v15

    long-to-int v3, v5

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    div-float v5, v4, v1

    sub-float/2addr v3, v5

    goto :goto_0

    :cond_0
    shr-long v5, p3, v15

    long-to-int v3, v5

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    :goto_0
    if-eqz p7, :cond_1

    and-long v5, p3, v16

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    div-float v1, v2, v1

    sub-float/2addr v5, v1

    goto :goto_1

    :cond_1
    and-long v5, p3, v16

    long-to-int v1, v5

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    :goto_1
    invoke-interface {v11, v0}, LD1/c;->o0(F)F

    move-result v1

    invoke-interface/range {p0 .. p0}, LQ0/d;->a()J

    move-result-wide v6

    shr-long/2addr v6, v15

    long-to-int v6, v6

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    sub-float/2addr v6, v4

    invoke-interface {v11, v0}, LD1/c;->o0(F)F

    move-result v7

    sub-float/2addr v6, v7

    invoke-static {v3, v1, v6}, LO3/y3;->d(FFF)F

    move-result v18

    invoke-interface {v11, v0}, LD1/c;->o0(F)F

    move-result v1

    invoke-interface/range {p0 .. p0}, LQ0/d;->a()J

    move-result-wide v6

    and-long v6, v6, v16

    long-to-int v3, v6

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    sub-float/2addr v3, v2

    invoke-interface {v11, v0}, LD1/c;->o0(F)F

    move-result v0

    sub-float/2addr v3, v0

    invoke-static {v5, v1, v3}, LO3/y3;->d(FFF)F

    move-result v19

    invoke-static/range {v18 .. v18}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    invoke-static/range {v19 .. v19}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v5, v3

    shl-long/2addr v0, v15

    and-long v5, v5, v16

    or-long/2addr v5, v0

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    shl-long/2addr v0, v15

    and-long v2, v2, v16

    or-long v7, v0, v2

    const/4 v0, 0x4

    int-to-float v0, v0

    invoke-interface {v11, v0}, LD1/c;->o0(F)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v3, v0

    shl-long v0, v1, v15

    and-long v2, v3, v16

    or-long v9, v0, v2

    const/16 v20, 0xf0

    const/16 v21, 0x0

    move-object/from16 v0, p0

    move-wide/from16 v1, p5

    move-wide v3, v5

    move-wide v5, v7

    move-wide v7, v9

    move-object/from16 v9, v21

    move/from16 v10, v20

    invoke-static/range {v0 .. v10}, LQ0/d;->x(LQ0/d;JJJJLQ0/g;I)V

    add-float v18, v18, v13

    add-float v19, v19, v14

    invoke-static/range {v18 .. v18}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    invoke-static/range {v19 .. v19}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    shl-long/2addr v0, v15

    and-long v2, v2, v16

    or-long/2addr v0, v2

    const/16 v2, 0xfa

    const-wide/16 v3, 0x0

    move-object/from16 p1, v12

    move-wide/from16 p2, v3

    move-wide/from16 p4, v0

    move/from16 p6, v2

    invoke-static/range {p0 .. p6}, Lr1/D;->e(LQ0/d;Lr1/J;JJI)V

    return-void
.end method

.method public static final d(FF)Ljava/lang/String;
    .locals 1

    div-float/2addr p0, p1

    const/high16 p1, 0x41200000    # 10.0f

    mul-float/2addr p0, p1

    invoke-static {p0}, LM4/a;->f(F)I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p0, p1

    float-to-int p1, p0

    int-to-float v0, p1

    cmpg-float v0, p0, v0

    if-nez v0, :cond_0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static final e(LQ0/d;LN0/c;J)V
    .locals 15

    const v0, 0x3e0f5c29    # 0.14f

    move-wide/from16 v2, p2

    invoke-static {v2, v3, v0}, LO0/u;->b(JF)J

    move-result-wide v5

    invoke-virtual/range {p1 .. p1}, LN0/c;->d()J

    move-result-wide v7

    invoke-virtual/range {p1 .. p1}, LN0/c;->c()J

    move-result-wide v9

    const/16 v12, 0x78

    const/4 v11, 0x0

    move-object v4, p0

    invoke-static/range {v4 .. v12}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    invoke-virtual/range {p1 .. p1}, LN0/c;->d()J

    move-result-wide v4

    invoke-virtual/range {p1 .. p1}, LN0/c;->c()J

    move-result-wide v6

    new-instance v0, LQ0/g;

    const-wide/high16 v8, 0x3ff8000000000000L    # 1.5

    double-to-float v1, v8

    move-object v14, p0

    invoke-interface {p0, v1}, LD1/c;->o0(F)F

    move-result v9

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v10, 0x0

    const/16 v13, 0x1e

    move-object v8, v0

    invoke-direct/range {v8 .. v13}, LQ0/g;-><init>(FFIII)V

    const/16 v9, 0x68

    move-object v1, p0

    move-wide/from16 v2, p2

    invoke-static/range {v1 .. v9}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    return-void
.end method

.method public static final f(LN0/c;LN0/c;)Z
    .locals 2

    iget v0, p1, LN0/c;->a:F

    iget v1, p0, LN0/c;->a:F

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    iget v0, p1, LN0/c;->c:F

    iget v1, p0, LN0/c;->c:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    iget v0, p1, LN0/c;->b:F

    iget v1, p0, LN0/c;->b:F

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    iget p1, p1, LN0/c;->d:F

    iget p0, p0, LN0/c;->d:F

    cmpg-float p0, p1, p0

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static final g(LQ0/d;LN0/c;FLr1/L;J)V
    .locals 13

    move-object v0, p1

    move v1, p2

    iget v2, v0, LN0/c;->c:F

    iget v3, v0, LN0/c;->a:F

    sub-float/2addr v2, v3

    invoke-static {v2, p2}, LI2/n;->d(FF)Ljava/lang/String;

    move-result-object v2

    iget v4, v0, LN0/c;->b:F

    iget v0, v0, LN0/c;->d:F

    sub-float v4, v0, v4

    invoke-static {v4, p2}, LI2/n;->d(FF)Ljava/lang/String;

    move-result-object v1

    const-string v4, " \u00d7 "

    invoke-static {v2, v4, v1}, LA/f;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v1, 0x4

    int-to-float v1, v1

    move-object v2, p0

    invoke-interface {p0, v1}, LD1/c;->o0(F)F

    move-result v1

    add-float/2addr v1, v0

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v3, v0

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    const/16 v5, 0x20

    shl-long/2addr v3, v5

    const-wide v5, 0xffffffffL

    and-long/2addr v0, v5

    or-long v8, v3, v0

    const/4 v12, 0x0

    move-object v5, p0

    move-object/from16 v6, p3

    move-wide/from16 v10, p4

    invoke-static/range {v5 .. v12}, LI2/n;->c(LQ0/d;Lr1/L;Ljava/lang/String;JJZ)V

    return-void
.end method

.method public static final h(Lkotlin/jvm/internal/u;Ljava/util/HashMap;Ljava/util/Set;Lo1/o;)V
    .locals 11

    invoke-virtual {p3}, Lo1/o;->k()Lo1/j;

    move-result-object v0

    sget-object v1, Lo1/t;->x:Lo1/w;

    iget-object v0, v0, Lo1/j;->I:LO/L;

    invoke-virtual {v0, v1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    :cond_0
    check-cast v0, Ljava/lang/String;

    const-string v2, "admin-overlay"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    iget-object v3, p3, Lo1/o;->c:Lg1/I;

    if-eqz v2, :cond_1

    iput-object v3, p0, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    return-void

    :cond_1
    invoke-virtual {p3}, Lo1/o;->k()Lo1/j;

    move-result-object v2

    sget-object v4, Lo1/t;->z:Lo1/w;

    iget-object v2, v2, Lo1/j;->I:LO/L;

    invoke-virtual {v2, v4}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_2

    move-object v2, v1

    :cond_2
    move-object v4, v2

    check-cast v4, Ljava/util/List;

    if-eqz v4, :cond_3

    new-instance v8, LE0/g;

    const/4 v2, 0x6

    invoke-direct {v8, v2}, LE0/g;-><init>(I)V

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v5, " "

    const/16 v9, 0x1e

    invoke-static/range {v4 .. v9}, Ly4/l;->w(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LK4/c;I)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_3
    move-object v2, v1

    :goto_0
    invoke-virtual {p3}, Lo1/o;->k()Lo1/j;

    move-result-object v4

    sget-object v5, Lo1/t;->a:Lo1/w;

    iget-object v4, v4, Lo1/j;->I:LO/L;

    invoke-virtual {v4, v5}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_4

    move-object v4, v1

    :cond_4
    move-object v5, v4

    check-cast v5, Ljava/util/List;

    if-eqz v5, :cond_5

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-string v6, " "

    const/4 v7, 0x0

    const/16 v10, 0x3e

    invoke-static/range {v5 .. v10}, Ly4/l;->w(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LK4/c;I)Ljava/lang/String;

    move-result-object v1

    :cond_5
    if-nez v2, :cond_7

    if-nez v1, :cond_6

    goto :goto_1

    :cond_6
    move-object v0, v1

    goto :goto_1

    :cond_7
    move-object v0, v2

    :goto_1
    if-eqz v0, :cond_8

    iget v1, v3, Lg1/I;->J:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x18

    invoke-static {v2, v0}, LS4/j;->x(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    :goto_2
    if-eqz v3, :cond_9

    invoke-interface {p2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {v3}, Lg1/I;->u()Lg1/I;

    move-result-object v3

    goto :goto_2

    :cond_9
    const/4 v0, 0x7

    const/4 v1, 0x0

    invoke-static {p3, v1, v0}, Lo1/o;->j(Lo1/o;ZI)Ljava/util/List;

    move-result-object p3

    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_3
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo1/o;

    invoke-static {p0, p1, p2, v0}, LI2/n;->h(Lkotlin/jvm/internal/u;Ljava/util/HashMap;Ljava/util/Set;Lo1/o;)V

    goto :goto_3

    :cond_a
    return-void
.end method

.method public static final i(LQ0/d;Lr1/L;JJFF)V
    .locals 21

    move-object/from16 v10, p0

    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float v0, p6, v0

    if-gtz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x5

    int-to-float v0, v0

    invoke-interface {v10, v0}, LD1/c;->o0(F)F

    move-result v11

    const-wide/high16 v0, 0x3ff8000000000000L    # 1.5

    double-to-float v0, v0

    invoke-interface {v10, v0}, LD1/c;->o0(F)F

    move-result v12

    const/4 v8, 0x0

    sget-wide v13, LI2/n;->c:J

    const/16 v9, 0x1f0

    move-object/from16 v0, p0

    move-wide v1, v13

    move-wide/from16 v3, p2

    move-wide/from16 v5, p4

    move v7, v12

    invoke-static/range {v0 .. v9}, LQ0/d;->F(LQ0/d;JJJFII)V

    const-wide v15, 0xffffffffL

    and-long v0, p2, v15

    long-to-int v9, v0

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    and-long v1, p4, v15

    long-to-int v8, v1

    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    cmpg-float v0, v0, v1

    const/16 v17, 0x20

    if-nez v0, :cond_1

    shr-long v0, p2, v17

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    sub-float/2addr v2, v11

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v3, v1

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    shl-long v3, v3, v17

    and-long/2addr v1, v15

    or-long/2addr v3, v1

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    add-float/2addr v1, v11

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v5, v0

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    shl-long v5, v5, v17

    and-long/2addr v0, v15

    or-long/2addr v5, v0

    const/16 v18, 0x1f0

    const/16 v19, 0x0

    move-object/from16 v0, p0

    move-wide v1, v13

    move v7, v12

    move/from16 v20, v8

    move/from16 v8, v19

    move/from16 v19, v9

    move/from16 v9, v18

    invoke-static/range {v0 .. v9}, LQ0/d;->F(LQ0/d;JJJFII)V

    shr-long v0, p4, v17

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    invoke-static/range {v20 .. v20}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    sub-float/2addr v2, v11

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v3, v1

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    shl-long v3, v3, v17

    and-long/2addr v1, v15

    or-long/2addr v3, v1

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    invoke-static/range {v20 .. v20}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    add-float/2addr v1, v11

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v5, v0

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    shl-long v5, v5, v17

    and-long/2addr v0, v15

    or-long/2addr v5, v0

    const/16 v9, 0x1f0

    const/4 v8, 0x0

    move-object/from16 v0, p0

    move-wide v1, v13

    move v7, v12

    invoke-static/range {v0 .. v9}, LQ0/d;->F(LQ0/d;JJJFII)V

    goto/16 :goto_0

    :cond_1
    move/from16 v20, v8

    move/from16 v19, v9

    shr-long v0, p2, v17

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    sub-float/2addr v1, v11

    invoke-static/range {v19 .. v19}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v3, v1

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    shl-long v3, v3, v17

    and-long/2addr v1, v15

    or-long/2addr v3, v1

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    add-float/2addr v0, v11

    invoke-static/range {v19 .. v19}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v5, v0

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    shl-long v5, v5, v17

    and-long/2addr v0, v15

    or-long/2addr v5, v0

    const/16 v9, 0x1f0

    const/4 v8, 0x0

    move-object/from16 v0, p0

    move-wide v1, v13

    move v7, v12

    invoke-static/range {v0 .. v9}, LQ0/d;->F(LQ0/d;JJJFII)V

    shr-long v0, p4, v17

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    sub-float/2addr v1, v11

    invoke-static/range {v20 .. v20}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v3, v1

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v1, v1

    shl-long v3, v3, v17

    and-long/2addr v1, v15

    or-long/2addr v3, v1

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    add-float/2addr v0, v11

    invoke-static/range {v20 .. v20}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v5, v0

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    shl-long v5, v5, v17

    and-long/2addr v0, v15

    or-long/2addr v5, v0

    const/16 v9, 0x1f0

    const/4 v8, 0x0

    move-object/from16 v0, p0

    move-wide v1, v13

    move v7, v12

    invoke-static/range {v0 .. v9}, LQ0/d;->F(LQ0/d;JJJFII)V

    :goto_0
    invoke-static/range {p6 .. p7}, LI2/n;->d(FF)Ljava/lang/String;

    move-result-object v2

    shr-long v0, p2, v17

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    shr-long v3, p4, v17

    long-to-int v1, v3

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    add-float/2addr v1, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v1, v0

    invoke-static/range {v19 .. v19}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    invoke-static/range {v20 .. v20}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    add-float/2addr v4, v3

    div-float/2addr v4, v0

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v3, v3

    shl-long v0, v0, v17

    and-long/2addr v3, v15

    or-long/2addr v3, v0

    const/4 v7, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide v5, v13

    invoke-static/range {v0 .. v7}, LI2/n;->c(LQ0/d;Lr1/L;Ljava/lang/String;JJZ)V

    return-void
.end method
