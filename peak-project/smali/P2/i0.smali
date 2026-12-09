.class public abstract LP2/i0;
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

    const-wide v0, 0xff0e0e0eL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LP2/i0;->a:J

    const-wide v0, 0xff8e8e93L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LP2/i0;->b:J

    const-wide v0, 0xffff383cL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LP2/i0;->c:J

    return-void
.end method

.method public static final a(LY2/g;LK4/a;Lv0/r;I)V
    .locals 33

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v4, p2

    move/from16 v5, p3

    const v2, -0x3b664400    # -1229.875f

    invoke-virtual {v4, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, v5, 0x6

    if-nez v2, :cond_1

    invoke-virtual {v4, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v2, v5

    goto :goto_1

    :cond_1
    move v2, v5

    :goto_1
    and-int/lit8 v3, v5, 0x30

    if-nez v3, :cond_3

    invoke-virtual {v4, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/16 v3, 0x20

    goto :goto_2

    :cond_2
    const/16 v3, 0x10

    :goto_2
    or-int/2addr v2, v3

    :cond_3
    and-int/lit8 v3, v2, 0x13

    const/16 v6, 0x12

    const/4 v15, 0x1

    const/4 v14, 0x0

    if-eq v3, v6, :cond_4

    move v3, v15

    goto :goto_3

    :cond_4
    move v3, v14

    :goto_3
    and-int/2addr v2, v15

    invoke-virtual {v4, v2, v3}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_9

    sget-object v2, LH0/n;->a:LH0/n;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v3

    const/16 v6, 0x43

    int-to-float v6, v6

    invoke-static {v3, v6}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v3

    const/16 v6, 0x18

    int-to-float v13, v6

    invoke-static {v13}, Le0/g;->b(F)Le0/f;

    move-result-object v6

    invoke-static {v3, v6}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v3

    sget-object v6, LO0/q;->a:LO0/L;

    sget-wide v7, LP2/i0;->a:J

    invoke-static {v3, v7, v8, v6}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v3

    sget-object v6, LL2/g;->J:LL2/g;

    invoke-static {v3, v14, v6, v1, v15}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v3

    sget-object v6, LH0/c;->I:LH0/h;

    invoke-static {v6, v14}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v6

    iget-wide v7, v4, Lv0/r;->T:J

    invoke-static {v7, v8}, Ljava/lang/Long;->hashCode(J)I

    move-result v7

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v8

    invoke-static {v3, v4}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    sget-object v9, Lg1/k;->f:Lg1/j;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v9, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v10, v4, Lv0/r;->S:Z

    if-eqz v10, :cond_5

    invoke-virtual {v4, v9}, Lv0/r;->k(LK4/a;)V

    goto :goto_4

    :cond_5
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_4
    sget-object v9, Lg1/j;->f:Lg1/h;

    invoke-static {v9, v6, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->e:Lg1/h;

    invoke-static {v6, v8, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->g:Lg1/h;

    iget-boolean v8, v4, Lv0/r;->S:Z

    if-nez v8, :cond_6

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7

    :cond_6
    invoke-static {v7, v4, v7, v6}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_7
    sget-object v6, Lg1/j;->d:Lg1/h;

    invoke-static {v6, v3, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v12, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    iget-object v3, v0, LY2/g;->b:Ljava/lang/String;

    sget-object v22, LO2/b;->d:Lr1/N;

    sget-wide v27, LO0/u;->c:J

    const/16 v6, 0xf

    int-to-float v11, v6

    const/16 v6, 0x30

    int-to-float v9, v6

    const/16 v16, 0x8

    const/4 v10, 0x0

    move-object v6, v2

    move v7, v11

    move v8, v11

    move/from16 v29, v11

    move/from16 v11, v16

    invoke-static/range {v6 .. v11}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v6

    move-object/from16 v23, v3

    move-object v3, v6

    const/16 v21, 0x0

    const/16 v24, 0x1b0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v16, 0x0

    move-object/from16 v30, v12

    move-wide/from16 v11, v16

    const/16 v16, 0x0

    move/from16 v31, v13

    move-object/from16 v13, v16

    move-object/from16 v14, v16

    const-wide/16 v16, 0x0

    move-wide/from16 v15, v16

    const/16 v17, 0x2

    const/16 v18, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x0

    const v25, 0x180c30

    const v26, 0xd7f8

    move-object/from16 v32, v2

    move-object/from16 v2, v23

    move-wide/from16 v4, v27

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    iget-object v2, v0, LY2/g;->c:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const/4 v15, 0x1

    if-ne v3, v15, :cond_8

    const-string v2, "1 set"

    goto :goto_5

    :cond_8
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const-string v3, " sets"

    invoke-static {v2, v3}, LA/f;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_5
    sget-object v22, LO2/b;->e:Lr1/N;

    const/16 v3, 0x28

    int-to-float v5, v3

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0xc

    move-object/from16 v3, v32

    move/from16 v4, v29

    invoke-static/range {v3 .. v8}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v3

    const/16 v21, 0x0

    const/16 v24, 0x1b0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v4, 0x0

    move-wide v15, v4

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/high16 v25, 0x180000

    const v26, 0xfff8

    move-wide/from16 v4, v27

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const v2, 0x7f070074

    move-object/from16 v10, p2

    const/4 v3, 0x0

    invoke-static {v2, v10, v3}, LP3/V;->a(ILv0/r;I)LT0/b;

    move-result-object v2

    sget-object v3, LH0/c;->K:LH0/h;

    move-object/from16 v5, v30

    move-object/from16 v4, v32

    invoke-virtual {v5, v4, v3}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v16

    const/16 v17, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x9

    move/from16 v18, v29

    move/from16 v19, v29

    invoke-static/range {v16 .. v21}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v3

    move/from16 v4, v31

    invoke-static {v3, v4}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v4

    const/4 v3, 0x0

    sget-wide v5, LP2/i0;->b:J

    const/16 v8, 0xc30

    const/4 v9, 0x0

    move-object/from16 v7, p2

    invoke-static/range {v2 .. v9}, LO3/Q2;->a(LT0/b;Ljava/lang/String;LH0/q;JLv0/r;II)V

    const/4 v2, 0x1

    invoke-virtual {v10, v2}, Lv0/r;->p(Z)V

    goto :goto_6

    :cond_9
    move-object v10, v4

    invoke-virtual/range {p2 .. p2}, Lv0/r;->U()V

    :goto_6
    invoke-virtual/range {p2 .. p2}, Lv0/r;->t()Lv0/p0;

    move-result-object v2

    if-eqz v2, :cond_a

    new-instance v3, LD0/e;

    const/4 v4, 0x3

    move/from16 v5, p3

    invoke-direct {v3, v0, v1, v5, v4}, LD0/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v3, v2, Lv0/p0;->d:LK4/e;

    :cond_a
    return-void
.end method

.method public static final b(LY2/g;LK4/c;Lv0/r;I)V
    .locals 4

    const v0, 0x64b061de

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

    if-nez v1, :cond_3

    invoke-virtual {p2, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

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

    const/16 v2, 0x12

    const/4 v3, 0x1

    if-eq v1, v2, :cond_4

    move v1, v3

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    :goto_3
    and-int/2addr v0, v3

    invoke-virtual {p2, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance v0, LA1/a;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1, p1}, LA1/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const v1, 0x1ffed08a

    invoke-static {v1, v0, p2}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x30

    invoke-static {v1, v0, p2, v2, v3}, LL2/e;->a(LH0/q;LD0/g;Lv0/r;II)V

    goto :goto_4

    :cond_5
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_4
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_6

    new-instance v0, LD0/e;

    const/4 v1, 0x2

    invoke-direct {v0, p0, p1, p3, v1}, LD0/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_6
    return-void
.end method

.method public static final c(LK4/a;LH0/q;Lv0/r;I)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v12, p2

    move/from16 v13, p3

    const v2, 0xe1ae238

    invoke-virtual {v12, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, v13, 0x6

    if-nez v2, :cond_1

    invoke-virtual {v12, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v2, v13

    goto :goto_1

    :cond_1
    move v2, v13

    :goto_1
    and-int/lit8 v3, v13, 0x30

    if-nez v3, :cond_3

    invoke-virtual {v12, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/16 v3, 0x20

    goto :goto_2

    :cond_2
    const/16 v3, 0x10

    :goto_2
    or-int/2addr v2, v3

    :cond_3
    and-int/lit8 v3, v2, 0x13

    const/4 v14, 0x1

    const/16 v4, 0x12

    if-eq v3, v4, :cond_4

    move v3, v14

    goto :goto_3

    :cond_4
    const/4 v3, 0x0

    :goto_3
    and-int/2addr v2, v14

    invoke-virtual {v12, v2, v3}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_e

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-ne v2, v3, :cond_5

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v2

    invoke-virtual {v12, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v2, Lv0/Y;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v3, :cond_6

    const/4 v4, 0x0

    invoke-static {v4}, LR/d;->a(F)LR/c;

    move-result-object v4

    invoke-virtual {v12, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast v4, LR/c;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v3, :cond_7

    invoke-static/range {p2 .. p2}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v6

    invoke-virtual {v12, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    move-object v8, v6

    check-cast v8, LU4/w;

    invoke-static/range {p2 .. p2}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v7

    invoke-static {v0, v12}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v11

    const/16 v6, 0x58

    int-to-float v6, v6

    invoke-static {v6}, Le0/g;->b(F)Le0/f;

    move-result-object v15

    const/16 v6, 0x61

    int-to-float v6, v6

    const/16 v9, 0x1f

    int-to-float v9, v9

    invoke-static {v1, v6, v9}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v10

    sget-object v9, Lx4/n;->a:Lx4/n;

    invoke-virtual {v12, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    invoke-virtual {v12, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    or-int v6, v6, v16

    invoke-virtual {v12, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    or-int v6, v6, v16

    invoke-virtual {v12, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v16

    or-int v6, v6, v16

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    if-nez v6, :cond_9

    if-ne v14, v3, :cond_8

    goto :goto_4

    :cond_8
    move-object v5, v9

    move-object v0, v10

    goto :goto_5

    :cond_9
    :goto_4
    new-instance v14, LP2/Z;

    move-object v6, v14

    move-object v5, v9

    move-object v9, v4

    move-object v0, v10

    move-object v10, v2

    invoke-direct/range {v6 .. v11}, LP2/Z;-><init>(LL2/j;LU4/w;LR/c;Lv0/Y;Lv0/Y;)V

    invoke-virtual {v12, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_5
    check-cast v14, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v0, v5, v14}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v0

    sget-object v5, LH0/c;->I:LH0/h;

    const/4 v6, 0x0

    invoke-static {v5, v6}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v5

    iget-wide v6, v12, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v0, v12}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    sget-object v8, Lg1/k;->f:Lg1/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v9, v12, Lv0/r;->S:Z

    if-eqz v9, :cond_a

    invoke-virtual {v12, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_6

    :cond_a
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_6
    sget-object v8, Lg1/j;->f:Lg1/h;

    invoke-static {v8, v5, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->e:Lg1/h;

    invoke-static {v5, v7, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->g:Lg1/h;

    iget-boolean v7, v12, Lv0/r;->S:Z

    if-nez v7, :cond_b

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_c

    :cond_b
    invoke-static {v6, v12, v6, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_c
    sget-object v5, Lg1/j;->d:Lg1/h;

    invoke-static {v5, v0, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_d

    new-instance v0, LN2/p;

    const/16 v3, 0xc

    invoke-direct {v0, v3}, LN2/p;-><init>(I)V

    invoke-virtual {v12, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_d
    check-cast v0, LK4/c;

    new-instance v3, LP2/O;

    const/4 v5, 0x0

    invoke-direct {v3, v15, v5, v4}, LP2/O;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const v4, 0x64b4750f

    invoke-static {v4, v3, v12}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v8

    const-string v6, "holdToDelete"

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const v10, 0x186180

    const/16 v11, 0x2a

    move-object v4, v0

    move-object/from16 v9, p2

    invoke-static/range {v2 .. v11}, Landroidx/compose/animation/a;->b(Ljava/lang/Object;LH0/q;LK4/c;LH0/d;Ljava/lang/String;LK4/c;LD0/g;Lv0/r;II)V

    const/4 v0, 0x1

    invoke-virtual {v12, v0}, Lv0/r;->p(Z)V

    goto :goto_7

    :cond_e
    invoke-virtual/range {p2 .. p2}, Lv0/r;->U()V

    :goto_7
    invoke-virtual/range {p2 .. p2}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_f

    new-instance v2, LN2/t;

    const/4 v3, 0x1

    move-object/from16 v4, p0

    invoke-direct {v2, v4, v1, v13, v3}, LN2/t;-><init>(LK4/a;LH0/q;II)V

    iput-object v2, v0, Lv0/p0;->d:LK4/e;

    :cond_f
    return-void
.end method

.method public static final d(Ljava/lang/String;ZLjava/lang/String;LK4/a;Lv0/r;I)V
    .locals 40

    move/from16 v2, p1

    move-object/from16 v4, p3

    move-object/from16 v0, p4

    move/from16 v3, p5

    const v1, -0x1525bb44

    invoke-virtual {v0, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v3, 0x6

    if-nez v1, :cond_1

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v6, 0x4

    goto :goto_0

    :cond_0
    const/4 v6, 0x2

    :goto_0
    or-int/2addr v6, v3

    goto :goto_1

    :cond_1
    move-object/from16 v1, p0

    move v6, v3

    :goto_1
    and-int/lit8 v7, v3, 0x30

    if-nez v7, :cond_3

    invoke-virtual {v0, v2}, Lv0/r;->g(Z)Z

    move-result v7

    if-eqz v7, :cond_2

    const/16 v7, 0x20

    goto :goto_2

    :cond_2
    const/16 v7, 0x10

    :goto_2
    or-int/2addr v6, v7

    :cond_3
    and-int/lit16 v7, v3, 0x180

    if-nez v7, :cond_5

    move-object/from16 v7, p2

    invoke-virtual {v0, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    const/16 v8, 0x100

    goto :goto_3

    :cond_4
    const/16 v8, 0x80

    :goto_3
    or-int/2addr v6, v8

    goto :goto_4

    :cond_5
    move-object/from16 v7, p2

    :goto_4
    and-int/lit16 v8, v3, 0xc00

    if-nez v8, :cond_7

    invoke-virtual {v0, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    const/16 v8, 0x800

    goto :goto_5

    :cond_6
    const/16 v8, 0x400

    :goto_5
    or-int/2addr v6, v8

    :cond_7
    move v8, v6

    and-int/lit16 v6, v8, 0x493

    const/16 v9, 0x492

    const/4 v13, 0x0

    if-eq v6, v9, :cond_8

    const/4 v6, 0x1

    goto :goto_6

    :cond_8
    move v6, v13

    :goto_6
    and-int/lit8 v9, v8, 0x1

    invoke-virtual {v0, v9, v6}, Lv0/r;->R(IZ)Z

    move-result v6

    if-eqz v6, :cond_1e

    sget-object v6, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v0, v6}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LD1/c;

    const/16 v9, 0x41

    int-to-float v9, v9

    invoke-interface {v6, v9}, LD1/c;->o0(F)F

    move-result v12

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    sget-object v11, Lv0/n;->a:Lv0/U;

    const/4 v9, 0x0

    if-ne v6, v11, :cond_9

    invoke-static {v9}, LR/d;->a(F)LR/c;

    move-result-object v6

    invoke-virtual {v0, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    move-object v10, v6

    check-cast v10, LR/c;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v11, :cond_a

    invoke-static/range {p4 .. p4}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v6

    invoke-virtual {v0, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    check-cast v6, LU4/w;

    invoke-static/range {p4 .. p4}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v14

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v11, :cond_b

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v5}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v5

    invoke-virtual {v0, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v5, Lv0/Y;

    invoke-virtual {v0, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    invoke-virtual {v0, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v16, v16, v17

    invoke-virtual {v0, v12}, Lv0/r;->c(F)Z

    move-result v17

    or-int v16, v16, v17

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v16, :cond_c

    if-ne v9, v11, :cond_d

    :cond_c
    new-instance v9, LP2/P;

    invoke-direct {v9, v6, v10, v12}, LP2/P;-><init>(LU4/w;LR/c;F)V

    invoke-virtual {v0, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_d
    check-cast v9, LK4/c;

    invoke-static {v9, v0}, LV/V;->b(LK4/c;Lv0/r;)LV/a0;

    move-result-object v26

    sget-object v9, LH0/n;->a:LH0/n;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v9, v6}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v6

    const/16 v15, 0x12

    int-to-float v15, v15

    invoke-static {v6, v15}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v25

    sget-object v27, LV/v0;->J:LV/v0;

    invoke-virtual {v0, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    invoke-virtual {v0, v12}, Lv0/r;->c(F)Z

    move-result v15

    or-int/2addr v6, v15

    invoke-virtual {v0, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v15

    or-int/2addr v6, v15

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    if-nez v6, :cond_e

    if-ne v15, v11, :cond_f

    :cond_e
    new-instance v15, LP2/a0;

    const/16 v21, 0x0

    move-object/from16 v16, v15

    move-object/from16 v17, v10

    move/from16 v18, v12

    move-object/from16 v19, v14

    move-object/from16 v20, v5

    invoke-direct/range {v16 .. v21}, LP2/a0;-><init>(LR/c;FLL2/j;Lv0/Y;LB4/d;)V

    invoke-virtual {v0, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_f
    move-object/from16 v32, v15

    check-cast v32, LK4/f;

    const/16 v31, 0x0

    const/16 v33, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v34, 0xbc

    invoke-static/range {v25 .. v34}, LV/V;->a(LH0/q;LV/a0;LV/v0;ZLW/i;ZLK4/f;LK4/f;ZI)LH0/q;

    move-result-object v6

    sget-object v14, LH0/c;->I:LH0/h;

    invoke-static {v14, v13}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v14

    move-object/from16 v16, v14

    iget-wide v13, v0, Lv0/r;->T:J

    invoke-static {v13, v14}, Ljava/lang/Long;->hashCode(J)I

    move-result v13

    invoke-virtual/range {p4 .. p4}, Lv0/r;->l()Lv0/l0;

    move-result-object v14

    invoke-static {v6, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v6

    sget-object v17, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v15, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    iget-boolean v1, v0, Lv0/r;->S:Z

    if-eqz v1, :cond_10

    invoke-virtual {v0, v15}, Lv0/r;->k(LK4/a;)V

    goto :goto_7

    :cond_10
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_7
    sget-object v1, Lg1/j;->f:Lg1/h;

    move-object/from16 v3, v16

    invoke-static {v1, v3, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v14, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v14, Lg1/j;->g:Lg1/h;

    move-object/from16 v25, v5

    iget-boolean v5, v0, Lv0/r;->S:Z

    if-nez v5, :cond_11

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v5, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_12

    :cond_11
    invoke-static {v13, v0, v13, v14}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_12
    sget-object v5, Lg1/j;->d:Lg1/h;

    invoke-static {v5, v6, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    sget-object v7, LH0/c;->L:LH0/h;

    invoke-virtual {v6, v9, v7}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v6

    invoke-virtual {v0, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    if-nez v7, :cond_13

    if-ne v13, v11, :cond_14

    :cond_13
    new-instance v13, LL2/s;

    const/4 v7, 0x2

    invoke-direct {v13, v10, v7}, LL2/s;-><init>(LR/c;I)V

    invoke-virtual {v0, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_14
    check-cast v13, LK4/c;

    invoke-static {v6, v13}, Landroidx/compose/foundation/layout/b;->d(LH0/q;LK4/c;)LH0/q;

    move-result-object v6

    sget-object v7, LH0/c;->U:LH0/f;

    const/4 v13, 0x1

    invoke-static {v6, v7, v13}, Landroidx/compose/foundation/layout/c;->r(LH0/q;LH0/f;Z)LH0/q;

    move-result-object v6

    sget-object v7, LH0/c;->S:LH0/g;

    sget-object v13, LY/i;->a:LY/b;

    move-object/from16 v16, v10

    const/16 v10, 0x30

    invoke-static {v13, v7, v0, v10}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v7

    move-object v13, v11

    iget-wide v10, v0, Lv0/r;->T:J

    invoke-static {v10, v11}, Ljava/lang/Long;->hashCode(J)I

    move-result v10

    invoke-virtual/range {p4 .. p4}, Lv0/r;->l()Lv0/l0;

    move-result-object v11

    invoke-static {v6, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v6

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    move/from16 v19, v12

    iget-boolean v12, v0, Lv0/r;->S:Z

    if-eqz v12, :cond_15

    invoke-virtual {v0, v15}, Lv0/r;->k(LK4/a;)V

    goto :goto_8

    :cond_15
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_8
    invoke-static {v1, v7, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v3, v11, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v1, v0, Lv0/r;->S:Z

    if-nez v1, :cond_16

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    :cond_16
    invoke-static {v10, v0, v10, v14}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_17
    invoke-static {v5, v6, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, LO2/b;->b:Lr1/N;

    if-eqz v2, :cond_18

    sget-wide v5, LO0/u;->c:J

    :goto_9
    move-wide/from16 v30, v5

    goto :goto_a

    :cond_18
    sget-wide v5, LP2/i0;->b:J

    goto :goto_9

    :goto_a
    const/16 v3, 0x44

    int-to-float v3, v3

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {v3, v6, v5, v9}, Landroidx/compose/foundation/layout/c;->p(FFILH0/q;)LH0/q;

    move-result-object v6

    and-int/lit8 v3, v8, 0xe

    const/16 v5, 0x30

    or-int/lit8 v27, v3, 0x30

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-wide/16 v10, 0x0

    move-object/from16 v32, v9

    move-object/from16 v3, v16

    move-wide v9, v10

    const/4 v11, 0x0

    move-object v7, v13

    const/4 v12, 0x0

    move/from16 v5, v19

    const/4 v13, 0x0

    const/4 v14, 0x1

    const/16 v33, 0x0

    const-wide/16 v15, 0x0

    move-wide v14, v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x1

    const v28, 0x180d80

    const v29, 0xcff8

    move/from16 v35, v5

    move-object/from16 v36, v25

    move-object/from16 v5, p0

    move-object/from16 v38, v7

    move/from16 v37, v8

    move-wide/from16 v7, v30

    move-object/from16 v25, v1

    move-object/from16 v26, p4

    invoke-static/range {v5 .. v29}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move/from16 v5, v37

    shr-int/lit8 v6, v5, 0x6

    and-int/lit8 v6, v6, 0xe

    or-int/lit16 v6, v6, 0x180

    move/from16 v27, v6

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/4 v6, 0x0

    sget-wide v7, LP2/i0;->b:J

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x1

    const v28, 0x180d80

    const v29, 0xcffa

    move/from16 v39, v5

    move-object/from16 v5, p2

    move-object/from16 v25, v1

    move-object/from16 v26, p4

    invoke-static/range {v5 .. v29}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/16 v5, 0x8

    int-to-float v5, v5

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v18, 0x0

    const/16 v21, 0xe

    move-object/from16 v16, v32

    move/from16 v17, v5

    invoke-static/range {v16 .. v21}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v5

    invoke-virtual {v0, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    move/from16 v7, v35

    invoke-virtual {v0, v7}, Lv0/r;->c(F)Z

    move-result v8

    or-int/2addr v6, v8

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v6, :cond_19

    move-object/from16 v6, v38

    if-ne v8, v6, :cond_1a

    goto :goto_b

    :cond_19
    move-object/from16 v6, v38

    :goto_b
    new-instance v8, LL2/l;

    const/4 v9, 0x4

    invoke-direct {v8, v3, v7, v9}, LL2/l;-><init>(LR/c;FI)V

    invoke-virtual {v0, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1a
    check-cast v8, LK4/c;

    invoke-static {v5, v8}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v3

    sget-object v5, Lx4/n;->a:Lx4/n;

    move/from16 v7, v39

    and-int/lit16 v7, v7, 0x1c00

    const/16 v8, 0x800

    if-ne v7, v8, :cond_1b

    const/4 v15, 0x1

    goto :goto_c

    :cond_1b
    move/from16 v15, v33

    :goto_c
    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-nez v15, :cond_1c

    if-ne v7, v6, :cond_1d

    :cond_1c
    new-instance v7, LP2/b0;

    const/4 v6, 0x0

    move-object/from16 v8, v36

    invoke-direct {v7, v4, v6, v8}, LP2/b0;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v0, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1d
    check-cast v7, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v3, v5, v7}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v6

    const/16 v24, 0x0

    const/16 v27, 0x186

    const-string v5, "delete"

    sget-wide v7, LP2/i0;->c:J

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x1

    const/16 v23, 0x0

    const v28, 0x180d80

    const v29, 0xcff8

    move-object/from16 v25, v1

    move-object/from16 v26, p4

    invoke-static/range {v5 .. v29}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    goto :goto_d

    :cond_1e
    invoke-virtual/range {p4 .. p4}, Lv0/r;->U()V

    :goto_d
    invoke-virtual/range {p4 .. p4}, Lv0/r;->t()Lv0/p0;

    move-result-object v6

    if-eqz v6, :cond_1f

    new-instance v7, LP2/S;

    move-object v0, v7

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p5

    invoke-direct/range {v0 .. v5}, LP2/S;-><init>(Ljava/lang/String;ZLjava/lang/String;LK4/a;I)V

    iput-object v7, v6, Lv0/p0;->d:LK4/e;

    :cond_1f
    return-void
.end method

.method public static final e(Ljava/lang/String;Ljava/lang/String;LH0/q;JLv0/r;II)V
    .locals 37

    move-object/from16 v3, p2

    move-object/from16 v0, p5

    move/from16 v2, p6

    const v1, -0x78935cc

    invoke-virtual {v0, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v2, 0x6

    if-nez v1, :cond_1

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x4

    goto :goto_0

    :cond_0
    const/4 v4, 0x2

    :goto_0
    or-int/2addr v4, v2

    goto :goto_1

    :cond_1
    move-object/from16 v1, p0

    move v4, v2

    :goto_1
    and-int/lit8 v5, v2, 0x30

    const/16 v6, 0x10

    move-object/from16 v7, p1

    if-nez v5, :cond_3

    invoke-virtual {v0, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/16 v5, 0x20

    goto :goto_2

    :cond_2
    move v5, v6

    :goto_2
    or-int/2addr v4, v5

    :cond_3
    and-int/lit16 v5, v2, 0x180

    if-nez v5, :cond_5

    invoke-virtual {v0, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/16 v5, 0x100

    goto :goto_3

    :cond_4
    const/16 v5, 0x80

    :goto_3
    or-int/2addr v4, v5

    :cond_5
    and-int/lit8 v5, p7, 0x8

    if-eqz v5, :cond_7

    or-int/lit16 v4, v4, 0xc00

    :cond_6
    move-wide/from16 v8, p3

    goto :goto_5

    :cond_7
    and-int/lit16 v8, v2, 0xc00

    if-nez v8, :cond_6

    move-wide/from16 v8, p3

    invoke-virtual {v0, v8, v9}, Lv0/r;->e(J)Z

    move-result v10

    if-eqz v10, :cond_8

    const/16 v10, 0x800

    goto :goto_4

    :cond_8
    const/16 v10, 0x400

    :goto_4
    or-int/2addr v4, v10

    :goto_5
    and-int/lit16 v10, v4, 0x493

    const/4 v15, 0x1

    const/16 v11, 0x492

    const/4 v12, 0x0

    if-eq v10, v11, :cond_9

    move v10, v15

    goto :goto_6

    :cond_9
    move v10, v12

    :goto_6
    and-int/lit8 v11, v4, 0x1

    invoke-virtual {v0, v11, v10}, Lv0/r;->R(IZ)Z

    move-result v10

    if-eqz v10, :cond_e

    if-eqz v5, :cond_a

    sget-wide v8, LO0/u;->c:J

    :cond_a
    move-wide/from16 v29, v8

    const/16 v5, 0xb0

    int-to-float v5, v5

    invoke-static {v3, v5}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v5

    const/16 v8, 0x18

    int-to-float v8, v8

    invoke-static {v8}, Le0/g;->b(F)Le0/f;

    move-result-object v8

    invoke-static {v5, v8}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v5

    sget-object v8, LO0/q;->a:LO0/L;

    sget-wide v9, LP2/i0;->a:J

    invoke-static {v5, v9, v10, v8}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v5

    sget-object v8, LH0/c;->I:LH0/h;

    invoke-static {v8, v12}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v8

    iget-wide v9, v0, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v9

    invoke-virtual/range {p5 .. p5}, Lv0/r;->l()Lv0/l0;

    move-result-object v10

    invoke-static {v5, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v5

    sget-object v11, Lg1/k;->f:Lg1/j;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->d0()V

    iget-boolean v12, v0, Lv0/r;->S:Z

    if-eqz v12, :cond_b

    invoke-virtual {v0, v11}, Lv0/r;->k(LK4/a;)V

    goto :goto_7

    :cond_b
    invoke-virtual/range {p5 .. p5}, Lv0/r;->n0()V

    :goto_7
    sget-object v11, Lg1/j;->f:Lg1/h;

    invoke-static {v11, v8, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v8, Lg1/j;->e:Lg1/h;

    invoke-static {v8, v10, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v8, Lg1/j;->g:Lg1/h;

    iget-boolean v10, v0, Lv0/r;->S:Z

    if-nez v10, :cond_c

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v10, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_d

    :cond_c
    invoke-static {v9, v0, v9, v8}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_d
    sget-object v8, Lg1/j;->d:Lg1/h;

    invoke-static {v8, v5, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v13, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    sget-object v31, LO2/b;->d:Lr1/N;

    sget-wide v24, LO0/u;->c:J

    sget-object v14, LH0/n;->a:LH0/n;

    const/16 v5, 0xb

    int-to-float v12, v5

    int-to-float v6, v6

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0xc

    move-object/from16 v16, v14

    move/from16 v17, v12

    move/from16 v18, v6

    invoke-static/range {v16 .. v21}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v5

    and-int/lit8 v8, v4, 0xe

    or-int/lit16 v8, v8, 0x1b0

    move/from16 v26, v8

    const/16 v22, 0x0

    const/16 v23, 0x0

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v16, 0x0

    move/from16 v32, v12

    move-object/from16 v12, v16

    const-wide/16 v16, 0x0

    move-object/from16 v33, v13

    move-object/from16 v34, v14

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move-object/from16 v15, v16

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/high16 v27, 0x180000

    const v28, 0xfff8

    move/from16 v35, v4

    move-object/from16 v4, p0

    move/from16 v36, v6

    move-wide/from16 v6, v24

    move-object/from16 v24, v31

    move-object/from16 v25, p5

    invoke-static/range {v4 .. v28}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v4, LH0/c;->O:LH0/h;

    move-object/from16 v5, v33

    move-object/from16 v6, v34

    invoke-virtual {v5, v6, v4}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v7

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x6

    move/from16 v8, v32

    move/from16 v11, v36

    invoke-static/range {v7 .. v12}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v5

    shr-int/lit8 v4, v35, 0x3

    and-int/lit16 v4, v4, 0x38e

    move/from16 v26, v4

    const/16 v22, 0x0

    const/16 v23, 0x0

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/high16 v27, 0x180000

    const v28, 0xfff8

    move-object/from16 v4, p1

    move-wide/from16 v6, v29

    move-object/from16 v24, v31

    move-object/from16 v25, p5

    invoke-static/range {v4 .. v28}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Lv0/r;->p(Z)V

    move-wide/from16 v4, v29

    goto :goto_8

    :cond_e
    invoke-virtual/range {p5 .. p5}, Lv0/r;->U()V

    move-wide v4, v8

    :goto_8
    invoke-virtual/range {p5 .. p5}, Lv0/r;->t()Lv0/p0;

    move-result-object v8

    if-eqz v8, :cond_f

    new-instance v9, LL2/k;

    move-object v0, v9

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v6, p6

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, LL2/k;-><init>(Ljava/lang/String;Ljava/lang/String;LH0/q;JII)V

    iput-object v9, v8, Lv0/p0;->d:LK4/e;

    :cond_f
    return-void
.end method

.method public static final f(LP2/j0;LY2/f;ILK4/c;LK4/a;Lv0/r;I)V
    .locals 15

    move-object/from16 v0, p5

    move/from16 v6, p6

    const v1, 0x6b3a1caa

    invoke-virtual {v0, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v6, 0x6

    if-nez v1, :cond_1

    move-object v1, p0

    invoke-virtual {v0, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v2, v6

    goto :goto_1

    :cond_1
    move-object v1, p0

    move v2, v6

    :goto_1
    and-int/lit8 v3, v6, 0x30

    if-nez v3, :cond_3

    move-object/from16 v3, p1

    invoke-virtual {v0, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x20

    goto :goto_2

    :cond_2
    const/16 v4, 0x10

    :goto_2
    or-int/2addr v2, v4

    goto :goto_3

    :cond_3
    move-object/from16 v3, p1

    :goto_3
    and-int/lit16 v4, v6, 0x180

    if-nez v4, :cond_5

    move/from16 v4, p2

    invoke-virtual {v0, v4}, Lv0/r;->d(I)Z

    move-result v5

    if-eqz v5, :cond_4

    const/16 v5, 0x100

    goto :goto_4

    :cond_4
    const/16 v5, 0x80

    :goto_4
    or-int/2addr v2, v5

    goto :goto_5

    :cond_5
    move/from16 v4, p2

    :goto_5
    and-int/lit16 v5, v6, 0xc00

    if-nez v5, :cond_7

    move-object/from16 v5, p3

    invoke-virtual {v0, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    const/16 v7, 0x800

    goto :goto_6

    :cond_6
    const/16 v7, 0x400

    :goto_6
    or-int/2addr v2, v7

    goto :goto_7

    :cond_7
    move-object/from16 v5, p3

    :goto_7
    and-int/lit16 v7, v6, 0x6000

    move-object/from16 v13, p4

    if-nez v7, :cond_9

    invoke-virtual {v0, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    const/16 v7, 0x4000

    goto :goto_8

    :cond_8
    const/16 v7, 0x2000

    :goto_8
    or-int/2addr v2, v7

    :cond_9
    and-int/lit16 v7, v2, 0x2493

    const/16 v8, 0x2492

    const/4 v14, 0x1

    if-eq v7, v8, :cond_a

    move v7, v14

    goto :goto_9

    :cond_a
    const/4 v7, 0x0

    :goto_9
    and-int/2addr v2, v14

    invoke-virtual {v0, v2, v7}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_b

    new-instance v2, LP2/M;

    move-object v7, v2

    move-object/from16 v8, p1

    move-object v9, p0

    move-object/from16 v10, p4

    move/from16 v11, p2

    move-object/from16 v12, p3

    invoke-direct/range {v7 .. v12}, LP2/M;-><init>(LY2/f;LP2/j0;LK4/a;ILK4/c;)V

    const v7, -0x7f924282

    invoke-static {v7, v2, v0}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v2

    const/4 v7, 0x0

    const/16 v8, 0x30

    invoke-static {v7, v2, v0, v8, v14}, LL2/e;->a(LH0/q;LD0/g;Lv0/r;II)V

    goto :goto_a

    :cond_b
    invoke-virtual/range {p5 .. p5}, Lv0/r;->U()V

    :goto_a
    invoke-virtual/range {p5 .. p5}, Lv0/r;->t()Lv0/p0;

    move-result-object v7

    if-eqz v7, :cond_c

    new-instance v8, LP2/L;

    move-object v0, v8

    move-object v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p6

    invoke-direct/range {v0 .. v6}, LP2/L;-><init>(LP2/j0;LY2/f;ILK4/c;LK4/a;I)V

    iput-object v8, v7, Lv0/p0;->d:LK4/e;

    :cond_c
    return-void
.end method

.method public static final g(LP2/j0;ILK4/a;LK4/e;LK4/a;Lv0/r;I)V
    .locals 33

    move-object/from16 v7, p0

    move-object/from16 v15, p2

    move-object/from16 v14, p3

    move-object/from16 v13, p4

    move-object/from16 v12, p5

    move/from16 v11, p6

    const-string v0, "onDelete"

    invoke-static {v15, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onDeleteSet"

    invoke-static {v14, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onClose"

    invoke-static {v13, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, -0x234a82d

    invoke-virtual {v12, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v11, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v12, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v11

    goto :goto_1

    :cond_1
    move v0, v11

    :goto_1
    and-int/lit8 v1, v11, 0x30

    move/from16 v10, p1

    if-nez v1, :cond_3

    invoke-virtual {v12, v10}, Lv0/r;->d(I)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, v11, 0x180

    if-nez v1, :cond_5

    invoke-virtual {v12, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v1, v11, 0xc00

    if-nez v1, :cond_7

    invoke-virtual {v12, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/16 v1, 0x800

    goto :goto_4

    :cond_6
    const/16 v1, 0x400

    :goto_4
    or-int/2addr v0, v1

    :cond_7
    and-int/lit16 v1, v11, 0x6000

    if-nez v1, :cond_9

    invoke-virtual {v12, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/16 v1, 0x4000

    goto :goto_5

    :cond_8
    const/16 v1, 0x2000

    :goto_5
    or-int/2addr v0, v1

    :cond_9
    move v6, v0

    and-int/lit16 v0, v6, 0x2493

    const/16 v1, 0x2492

    if-eq v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_6

    :cond_a
    const/4 v0, 0x0

    :goto_6
    and-int/lit8 v1, v6, 0x1

    invoke-virtual {v12, v1, v0}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_32

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-ne v0, v3, :cond_b

    iget-object v0, v7, LP2/j0;->e:LY2/f;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v12, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    move-object/from16 v16, v0

    check-cast v16, Lv0/Y;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    if-ne v0, v3, :cond_c

    invoke-static {v1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v12, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    check-cast v0, Lv0/Y;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v3, :cond_d

    invoke-static {v1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v5

    invoke-virtual {v12, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_d
    check-cast v5, Lv0/Y;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    const/16 v17, 0x0

    if-ne v8, v3, :cond_e

    invoke-static/range {v17 .. v17}, LR/d;->a(F)LR/c;

    move-result-object v8

    invoke-virtual {v12, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_e
    check-cast v8, LR/c;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v3, :cond_f

    invoke-static/range {v17 .. v17}, LR/d;->a(F)LR/c;

    move-result-object v9

    invoke-virtual {v12, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_f
    check-cast v9, LR/c;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v3, :cond_10

    invoke-static/range {p5 .. p5}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v2

    invoke-virtual {v12, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    check-cast v2, LU4/w;

    const v1, -0x47ab12bc

    invoke-virtual {v12, v1}, Lv0/r;->Z(I)V

    sget-object v1, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v12, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LD1/c;

    sget-object v4, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->a:Lv0/B;

    invoke-virtual {v12, v4}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/res/Configuration;

    iget v4, v4, Landroid/content/res/Configuration;->screenWidthDp:I

    int-to-float v4, v4

    invoke-interface {v1, v4}, LD1/c;->o0(F)F

    move-result v4

    const/4 v1, 0x0

    invoke-virtual {v12, v1}, Lv0/r;->p(Z)V

    sget-object v7, Lx4/n;->a:Lx4/n;

    invoke-virtual {v12, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v20

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v20, :cond_12

    if-ne v1, v3, :cond_11

    goto :goto_7

    :cond_11
    move/from16 v20, v4

    const/4 v4, 0x0

    goto :goto_8

    :cond_12
    :goto_7
    new-instance v1, LP2/d0;

    move/from16 v20, v4

    const/4 v4, 0x0

    invoke-direct {v1, v8, v4}, LP2/d0;-><init>(LR/c;LB4/d;)V

    invoke-virtual {v12, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_8
    check-cast v1, LK4/e;

    invoke-static {v1, v7, v12}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual {v12, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v12, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v19

    or-int v1, v1, v19

    invoke-virtual {v12, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v19

    or-int v1, v1, v19

    const v19, 0xe000

    and-int v4, v6, v19

    move-object/from16 v23, v0

    const/16 v0, 0x4000

    if-ne v4, v0, :cond_13

    const/4 v0, 0x1

    goto :goto_9

    :cond_13
    const/4 v0, 0x0

    :goto_9
    or-int/2addr v0, v1

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_15

    if-ne v1, v3, :cond_14

    goto :goto_a

    :cond_14
    move-object/from16 v25, v3

    move-object/from16 v27, v5

    move/from16 v28, v6

    move/from16 v26, v20

    move-object/from16 v24, v23

    const/4 v14, 0x1

    const/16 v21, 0x0

    move-object/from16 v23, v2

    goto :goto_b

    :cond_15
    :goto_a
    new-instance v4, LP2/T;

    const/16 v18, 0x0

    move-object/from16 v24, v23

    move-object v0, v4

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v1, v24

    move-object/from16 v23, v2

    move-object/from16 v25, v3

    move-object v3, v9

    move-object v15, v4

    move/from16 v26, v20

    move-object v4, v8

    move-object/from16 v27, v5

    const/4 v14, 0x1

    move-object/from16 v5, p4

    move/from16 v28, v6

    move/from16 v6, v18

    invoke-direct/range {v0 .. v6}, LP2/T;-><init>(Lv0/Y;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v12, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v1, v15

    :goto_b
    check-cast v1, LK4/a;

    const/4 v0, 0x0

    invoke-static {v0, v1, v12, v0, v14}, LO3/w4;->a(ZLK4/a;Lv0/r;II)V

    invoke-interface/range {v24 .. v24}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-interface/range {v16 .. v16}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LY2/f;

    iget-object v1, v1, LY2/f;->c:Ljava/util/List;

    invoke-static {v0, v1}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, LY2/g;

    move-object v15, v1

    goto :goto_c

    :cond_16
    move-object/from16 v15, v21

    :goto_c
    move-object/from16 v6, v27

    if-eqz v15, :cond_17

    invoke-interface {v6, v15}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_17
    sget-object v5, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    invoke-virtual {v12, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    move/from16 v4, v26

    invoke-virtual {v12, v4}, Lv0/r;->c(F)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v3, v25

    if-nez v0, :cond_18

    if-ne v1, v3, :cond_19

    :cond_18
    new-instance v1, LL2/l;

    const/4 v0, 0x5

    invoke-direct {v1, v8, v4, v0}, LL2/l;-><init>(LR/c;FI)V

    invoke-virtual {v12, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_19
    check-cast v1, LK4/c;

    invoke-static {v5, v1}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    sget-wide v1, LO0/u;->b:J

    sget-object v8, LO0/q;->a:LO0/L;

    invoke-static {v0, v1, v2, v8}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v0

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    if-ne v14, v3, :cond_1a

    sget-object v14, LP2/e0;->a:LP2/e0;

    invoke-virtual {v12, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1a
    check-cast v14, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v0, v7, v14}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v0

    sget-object v7, LH0/c;->I:LH0/h;

    move-wide/from16 v25, v1

    const/4 v14, 0x0

    invoke-static {v7, v14}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v1

    iget-wide v10, v12, Lv0/r;->T:J

    invoke-static {v10, v11}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual/range {p5 .. p5}, Lv0/r;->l()Lv0/l0;

    move-result-object v10

    invoke-static {v0, v12}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    sget-object v11, Lg1/k;->f:Lg1/j;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->d0()V

    iget-boolean v14, v12, Lv0/r;->S:Z

    if-eqz v14, :cond_1b

    invoke-virtual {v12, v11}, Lv0/r;->k(LK4/a;)V

    goto :goto_d

    :cond_1b
    invoke-virtual/range {p5 .. p5}, Lv0/r;->n0()V

    :goto_d
    sget-object v14, Lg1/j;->f:Lg1/h;

    invoke-static {v14, v1, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->e:Lg1/h;

    invoke-static {v1, v10, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v10, Lg1/j;->g:Lg1/h;

    move-object/from16 v27, v6

    iget-boolean v6, v12, Lv0/r;->S:Z

    if-nez v6, :cond_1c

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v6, v13}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1d

    :cond_1c
    invoke-static {v2, v12, v2, v10}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_1d
    sget-object v13, Lg1/j;->d:Lg1/h;

    invoke-static {v13, v0, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual {v12, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {v12, v4}, Lv0/r;->c(F)Z

    move-result v2

    or-int/2addr v0, v2

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v0, :cond_1e

    if-ne v2, v3, :cond_1f

    :cond_1e
    new-instance v2, LL2/l;

    const/4 v0, 0x6

    invoke-direct {v2, v9, v4, v0}, LL2/l;-><init>(LR/c;FI)V

    invoke-virtual {v12, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1f
    check-cast v2, LK4/c;

    invoke-static {v5, v2}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v7, v2}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v6

    move/from16 v22, v4

    move-object/from16 v18, v5

    iget-wide v4, v12, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual/range {p5 .. p5}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v0, v12}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    invoke-virtual/range {p5 .. p5}, Lv0/r;->d0()V

    iget-boolean v5, v12, Lv0/r;->S:Z

    if-eqz v5, :cond_20

    invoke-virtual {v12, v11}, Lv0/r;->k(LK4/a;)V

    goto :goto_e

    :cond_20
    invoke-virtual/range {p5 .. p5}, Lv0/r;->n0()V

    :goto_e
    invoke-static {v14, v6, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v1, v4, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v4, v12, Lv0/r;->S:Z

    if-nez v4, :cond_21

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_22

    :cond_21
    invoke-static {v2, v12, v2, v10}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_22
    invoke-static {v13, v0, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-interface/range {v16 .. v16}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, LY2/f;

    move-object/from16 v6, v23

    invoke-virtual {v12, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {v12, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v0, v4

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v0, :cond_24

    if-ne v4, v3, :cond_23

    goto :goto_f

    :cond_23
    move-object/from16 v5, v24

    goto :goto_10

    :cond_24
    :goto_f
    new-instance v4, LE0/f;

    const/4 v0, 0x1

    move-object/from16 v5, v24

    invoke-direct {v4, v6, v5, v9, v0}, LE0/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v12, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_10
    check-cast v4, LK4/c;

    move/from16 v0, v28

    and-int/lit8 v23, v0, 0xe

    move-object/from16 v24, v1

    shl-int/lit8 v1, v0, 0x3

    and-int/lit16 v1, v1, 0x380

    or-int v1, v23, v1

    shl-int/lit8 v23, v0, 0x6

    and-int v19, v23, v19

    or-int v19, v1, v19

    move v1, v0

    move-object/from16 v0, p0

    move/from16 v29, v1

    move-object/from16 v23, v14

    move-wide/from16 v31, v25

    move-object/from16 v25, v10

    move-object/from16 v10, v24

    move-object/from16 v24, v13

    move-wide/from16 v13, v31

    move-object v1, v2

    move/from16 v2, p1

    move-object/from16 v26, v10

    move-object v10, v3

    move-object v3, v4

    move-object/from16 v28, v11

    move/from16 v11, v22

    move-object/from16 v4, p2

    move-object/from16 v22, v7

    move-object/from16 v7, v18

    move-object/from16 v18, v5

    move-object/from16 v5, p5

    move-object/from16 v30, v6

    move/from16 v6, v19

    invoke-static/range {v0 .. v6}, LP2/i0;->f(LP2/j0;LY2/f;ILK4/c;LK4/a;Lv0/r;I)V

    const/4 v0, 0x1

    invoke-virtual {v12, v0}, Lv0/r;->p(Z)V

    invoke-virtual {v9}, LR/c;->d()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    cmpl-float v1, v1, v17

    const v2, 0x6f04d895

    if-lez v1, :cond_25

    const v1, -0x3e7888df

    invoke-virtual {v12, v1}, Lv0/r;->Z(I)V

    invoke-virtual {v9}, LR/c;->d()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    const v3, 0x3ee66666    # 0.45f

    mul-float/2addr v1, v3

    invoke-static {v13, v14, v1}, LO0/u;->b(JF)J

    move-result-wide v3

    invoke-static {v7, v3, v4, v8}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    const/4 v3, 0x0

    invoke-static {v1, v12, v3}, LY/l;->a(LH0/q;Lv0/r;I)V

    :goto_11
    invoke-virtual {v12, v3}, Lv0/r;->p(Z)V

    goto :goto_12

    :cond_25
    const/4 v3, 0x0

    invoke-virtual {v12, v2}, Lv0/r;->Z(I)V

    goto :goto_11

    :goto_12
    if-nez v15, :cond_27

    invoke-interface/range {v27 .. v27}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LY2/g;

    invoke-interface/range {v18 .. v18}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-eqz v3, :cond_26

    goto :goto_13

    :cond_26
    move-object/from16 v1, v21

    goto :goto_13

    :cond_27
    move-object v1, v15

    :goto_13
    if-eqz v1, :cond_31

    const v2, 0x6f6a743f

    invoke-virtual {v12, v2}, Lv0/r;->Z(I)V

    invoke-virtual {v12, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v12, v11}, Lv0/r;->c(F)Z

    move-result v3

    or-int/2addr v2, v3

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_28

    if-ne v3, v10, :cond_29

    :cond_28
    new-instance v3, LL2/l;

    const/4 v2, 0x7

    invoke-direct {v3, v9, v11, v2}, LL2/l;-><init>(LR/c;FI)V

    invoke-virtual {v12, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_29
    check-cast v3, LK4/c;

    invoke-static {v7, v3}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v2

    invoke-static {v2, v13, v14, v8}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    move-object/from16 v4, v22

    const/4 v3, 0x0

    invoke-static {v4, v3}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v4

    iget-wide v5, v12, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    invoke-virtual/range {p5 .. p5}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    invoke-static {v2, v12}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual/range {p5 .. p5}, Lv0/r;->d0()V

    iget-boolean v7, v12, Lv0/r;->S:Z

    if-eqz v7, :cond_2a

    move-object/from16 v7, v28

    invoke-virtual {v12, v7}, Lv0/r;->k(LK4/a;)V

    :goto_14
    move-object/from16 v7, v23

    goto :goto_15

    :cond_2a
    invoke-virtual/range {p5 .. p5}, Lv0/r;->n0()V

    goto :goto_14

    :goto_15
    invoke-static {v7, v4, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v4, v26

    invoke-static {v4, v6, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v4, v12, Lv0/r;->S:Z

    if-nez v4, :cond_2b

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2c

    :cond_2b
    move-object/from16 v4, v25

    goto :goto_17

    :cond_2c
    :goto_16
    move-object/from16 v4, v24

    goto :goto_18

    :goto_17
    invoke-static {v5, v12, v5, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_16

    :goto_18
    invoke-static {v4, v2, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move/from16 v2, v29

    and-int/lit16 v4, v2, 0x1c00

    const/16 v5, 0x800

    if-ne v4, v5, :cond_2d

    move v5, v0

    goto :goto_19

    :cond_2d
    move v5, v3

    :goto_19
    and-int/lit16 v2, v2, 0x380

    const/16 v4, 0x100

    if-ne v2, v4, :cond_2e

    move v2, v0

    goto :goto_1a

    :cond_2e
    move v2, v3

    :goto_1a
    or-int/2addr v2, v5

    move-object/from16 v4, v30

    invoke-virtual {v12, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v2, v5

    invoke-virtual {v12, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v2, v5

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v2, :cond_30

    if-ne v5, v10, :cond_2f

    goto :goto_1b

    :cond_2f
    move-object v6, v12

    goto :goto_1c

    :cond_30
    :goto_1b
    new-instance v5, LP2/K;

    const/4 v15, 0x0

    move-object v8, v5

    move-object v2, v9

    move-object/from16 v9, p3

    move-object/from16 v10, p2

    move-object/from16 v11, v18

    move-object v6, v12

    move-object/from16 v12, v16

    move-object v13, v4

    move-object v14, v2

    invoke-direct/range {v8 .. v15}, LP2/K;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v6, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_1c
    check-cast v5, LK4/c;

    invoke-static {v1, v5, v6, v3}, LP2/i0;->b(LY2/g;LK4/c;Lv0/r;I)V

    invoke-virtual {v6, v0}, Lv0/r;->p(Z)V

    :goto_1d
    invoke-virtual {v6, v3}, Lv0/r;->p(Z)V

    goto :goto_1e

    :cond_31
    move-object v6, v12

    const/4 v3, 0x0

    invoke-virtual {v6, v2}, Lv0/r;->Z(I)V

    goto :goto_1d

    :goto_1e
    invoke-virtual {v6, v0}, Lv0/r;->p(Z)V

    goto :goto_1f

    :cond_32
    move-object v6, v12

    invoke-virtual/range {p5 .. p5}, Lv0/r;->U()V

    :goto_1f
    invoke-virtual/range {p5 .. p5}, Lv0/r;->t()Lv0/p0;

    move-result-object v7

    if-eqz v7, :cond_33

    new-instance v8, LP2/L;

    move-object v0, v8

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p6

    invoke-direct/range {v0 .. v6}, LP2/L;-><init>(LP2/j0;ILK4/a;LK4/e;LK4/a;I)V

    iput-object v8, v7, Lv0/p0;->d:LK4/e;

    :cond_33
    return-void
.end method

.method public static final h(Ljava/util/List;LY2/f;LT/d;)I
    .locals 6

    const-string v0, "w"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    iget-wide v2, p1, LY2/f;->b:J

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, LY2/f;

    iget-wide v4, v4, LY2/f;->b:J

    cmp-long v2, v4, v2

    if-gez v2, :cond_0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p2, p0}, LT/d;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    new-instance v1, LX2/U;

    invoke-direct {v1, v0, p0, p2}, LX2/U;-><init>(Ljava/util/List;FLK4/c;)V

    iget-object p0, p1, LY2/f;->c:Ljava/util/List;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 p1, 0x0

    move p2, p1

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LY2/g;

    iget-object v2, v0, LY2/g;->b:Ljava/lang/String;

    iget-object v0, v0, LY2/g;->c:Ljava/util/List;

    invoke-virtual {v1, v2, v0}, LX2/U;->a(Ljava/lang/String;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    move v2, p1

    goto :goto_3

    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, p1

    :cond_3
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LX2/T;

    if-eqz v3, :cond_3

    add-int/lit8 v2, v2, 0x1

    if-ltz v2, :cond_4

    goto :goto_2

    :cond_4
    invoke-static {}, LP3/v5;->i()V

    const/4 p0, 0x0

    throw p0

    :cond_5
    :goto_3
    add-int/2addr p2, v2

    goto :goto_1

    :cond_6
    return p2
.end method

.method public static final i(LY2/f;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    const-string v0, "w"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object p0, p0, LY2/f;->c:Ljava/util/List;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LY2/g;

    sget-object v4, LY2/e;->c:Lx4/k;

    invoke-virtual {v4}, Lx4/k;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, LY2/b;

    iget-object v6, v6, LY2/b;->a:Ljava/lang/String;

    iget-object v7, v1, LY2/g;->b:Ljava/lang/String;

    invoke-static {v6, v7, v2}, LS4/q;->e(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_1

    :cond_2
    const/4 v5, 0x0

    :goto_1
    check-cast v5, LY2/b;

    if-eqz v5, :cond_0

    iget-object v2, v5, LY2/b;->b:Ljava/lang/String;

    if-nez v2, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :cond_4
    iget-object v1, v1, LY2/g;->c:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_5
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    const-string v0, "<get-entries>(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Iterable;

    new-instance v0, LP2/a;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, LP2/a;-><init>(I)V

    invoke-static {p0, v0}, Ly4/l;->I(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    return-object p1

    :cond_6
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    const-string v0, "<get-key>(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v4, "toLowerCase(...)"

    invoke-static {p1, v4}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, p0}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    if-eqz v2, :cond_7

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    mul-int/lit8 v5, v5, 0xa

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map$Entry;

    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    mul-int/lit8 p0, p0, 0x4

    if-lt v5, p0, :cond_7

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v4}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " and "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_7
    const-string p0, " workout"

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_2
    return-object p0
.end method
