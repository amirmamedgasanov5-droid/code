.class public final synthetic LV2/z0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:Landroid/content/Context;

.field public final synthetic J:Lv0/Y;

.field public final synthetic K:Lv0/Y;

.field public final synthetic L:LU4/w;

.field public final synthetic M:Ljava/lang/String;

.field public final synthetic N:LJ2/g;

.field public final synthetic O:Lv0/Y;

.field public final synthetic P:Lv0/Y;


# direct methods
.method public synthetic constructor <init>(LJ2/g;LU4/w;Landroid/content/Context;Ljava/lang/String;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, LV2/z0;->I:Landroid/content/Context;

    iput-object p5, p0, LV2/z0;->J:Lv0/Y;

    iput-object p6, p0, LV2/z0;->K:Lv0/Y;

    iput-object p2, p0, LV2/z0;->L:LU4/w;

    iput-object p4, p0, LV2/z0;->M:Ljava/lang/String;

    iput-object p1, p0, LV2/z0;->N:LJ2/g;

    iput-object p7, p0, LV2/z0;->O:Lv0/Y;

    iput-object p8, p0, LV2/z0;->P:Lv0/Y;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 42

    move-object/from16 v0, p0

    move-object/from16 v15, p1

    check-cast v15, Lv0/r;

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    and-int/lit8 v3, v2, 0x3

    const/4 v4, 0x2

    const/4 v6, 0x1

    if-eq v3, v4, :cond_0

    move v3, v6

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    and-int/2addr v2, v6

    invoke-virtual {v15, v2, v3}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_16

    const/16 v14, 0x10

    int-to-float v13, v14

    invoke-static {v13}, LY/i;->g(F)LY/g;

    move-result-object v2

    sget-object v11, LH0/n;->a:LH0/n;

    sget-object v12, LH0/c;->U:LH0/f;

    const/4 v10, 0x6

    invoke-static {v2, v12, v15, v10}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v2

    iget-wide v3, v15, Lv0/r;->T:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual {v15}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v11, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v5

    sget-object v7, Lg1/k;->f:Lg1/j;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v9, Lg1/j;->b:Lg1/i;

    invoke-virtual {v15}, Lv0/r;->d0()V

    iget-boolean v7, v15, Lv0/r;->S:Z

    if-eqz v7, :cond_1

    invoke-virtual {v15, v9}, Lv0/r;->k(LK4/a;)V

    goto :goto_1

    :cond_1
    invoke-virtual {v15}, Lv0/r;->n0()V

    :goto_1
    sget-object v8, Lg1/j;->f:Lg1/h;

    invoke-static {v8, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->e:Lg1/h;

    invoke-static {v7, v4, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->g:Lg1/h;

    iget-boolean v2, v15, Lv0/r;->S:Z

    if-nez v2, :cond_2

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v2, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    :cond_2
    invoke-static {v3, v15, v3, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_3
    sget-object v6, Lg1/j;->d:Lg1/h;

    invoke-static {v6, v5, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, LJ2/a;->a:LJ2/a;

    invoke-static {}, LJ2/a;->b()Z

    move-result v2

    sget-object v5, Lv0/n;->a:Lv0/U;

    iget-object v3, v0, LV2/z0;->I:Landroid/content/Context;

    const/16 v14, 0x14

    const/16 v27, 0xe

    if-nez v2, :cond_6

    const v2, 0x24106bc9

    invoke-virtual {v15, v2}, Lv0/r;->Z(I)V

    invoke-static/range {v27 .. v27}, LO3/D;->b(I)J

    move-result-wide v6

    invoke-static {v14}, LO3/D;->b(I)J

    move-result-wide v27

    sget-wide v29, LO2/a;->j:J

    const/16 v22, 0x0

    const/16 v24, 0xc06

    const-string v2, "sign in with Google (settings, cloud backup) to write here, or email us:"

    const/4 v4, 0x0

    move-object v14, v3

    move-object v3, v4

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    move-object v1, v14

    move-object v14, v4

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v25, 0x6

    const v26, 0x1fbf2

    move-object/from16 v31, v5

    move-wide/from16 v4, v29

    move-object/from16 p1, v15

    move-wide/from16 v15, v27

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v22, LO2/b;->f:Lr1/N;

    sget-wide v4, LO2/a;->i:J

    const/16 v21, 0x0

    const/16 v24, 0x6

    const-string v2, "amirmamedgasanov5@gmail.com"

    const/4 v3, 0x0

    const-wide/16 v6, 0x0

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

    const/16 v25, 0x0

    const v26, 0xfffa

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v15, p1

    invoke-virtual {v15, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_4

    move-object/from16 v5, v31

    if-ne v3, v5, :cond_5

    :cond_4
    new-instance v3, LN2/o;

    const/4 v2, 0x7

    invoke-direct {v3, v1, v2}, LN2/o;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v15, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    move-object v4, v3

    check-cast v4, LK4/a;

    const-string v2, "email us"

    const/4 v3, 0x0

    const/4 v6, 0x6

    const/4 v7, 0x2

    move-object v5, v15

    invoke-static/range {v2 .. v7}, LV2/S0;->a(Ljava/lang/String;ZLK4/a;Lv0/r;II)V

    const/4 v1, 0x0

    invoke-virtual {v15, v1}, Lv0/r;->p(Z)V

    move-object v1, v15

    :goto_2
    const/4 v2, 0x1

    goto/16 :goto_11

    :cond_6
    move-object v1, v3

    const v2, 0x241b32aa

    invoke-virtual {v15, v2}, Lv0/r;->Z(I)V

    iget-object v3, v0, LV2/z0;->J:Lv0/Y;

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    iget-object v14, v0, LV2/z0;->K:Lv0/Y;

    if-ne v10, v5, :cond_7

    new-instance v10, LV2/B0;

    move-object/from16 v16, v4

    const/4 v4, 0x0

    invoke-direct {v10, v3, v14, v4}, LV2/B0;-><init>(Lv0/Y;Lv0/Y;I)V

    invoke-virtual {v15, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_3

    :cond_7
    move-object/from16 v16, v4

    :goto_3
    move-object v4, v10

    check-cast v4, LK4/c;

    const-string v10, "describe the problem or idea"

    const/16 v17, 0x0

    const/16 v18, 0x1b0

    const/16 v19, 0x8

    move-object/from16 v22, v3

    move-object v3, v4

    move-object/from16 v33, v16

    move-object v4, v10

    move-object v10, v5

    move/from16 v5, v17

    move-object/from16 v34, v6

    move-object v6, v15

    move-object/from16 v35, v7

    move/from16 v7, v18

    move-object/from16 v26, v12

    move-object v12, v8

    move/from16 v8, v19

    invoke-static/range {v2 .. v8}, LV2/S0;->c(Ljava/lang/String;LK4/c;Ljava/lang/String;ILv0/r;II)V

    const/16 v8, 0xc

    int-to-float v2, v8

    invoke-static {v2}, LY/i;->g(F)LY/g;

    move-result-object v2

    sget-object v3, LH0/c;->S:LH0/g;

    const/16 v4, 0x36

    invoke-static {v2, v3, v15, v4}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v2

    iget-wide v3, v15, Lv0/r;->T:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual {v15}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v11, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v5

    invoke-virtual {v15}, Lv0/r;->d0()V

    iget-boolean v6, v15, Lv0/r;->S:Z

    if-eqz v6, :cond_8

    invoke-virtual {v15, v9}, Lv0/r;->k(LK4/a;)V

    goto :goto_4

    :cond_8
    invoke-virtual {v15}, Lv0/r;->n0()V

    :goto_4
    invoke-static {v12, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v2, v35

    invoke-static {v2, v4, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v2, v15, Lv0/r;->S:Z

    if-nez v2, :cond_9

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    :cond_9
    move-object/from16 v2, v33

    goto :goto_6

    :cond_a
    :goto_5
    move-object/from16 v2, v34

    goto :goto_7

    :goto_6
    invoke-static {v3, v15, v3, v2}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_5

    :goto_7
    invoke-static {v2, v5, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-interface/range {v22 .. v22}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, LS4/j;->r(Ljava/lang/CharSequence;)Z

    move-result v2

    iget-object v3, v0, LV2/z0;->O:Lv0/Y;

    if-nez v2, :cond_b

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_b

    const/4 v4, 0x1

    goto :goto_8

    :cond_b
    const/4 v4, 0x0

    :goto_8
    iget-object v2, v0, LV2/z0;->L:LU4/w;

    invoke-virtual {v15, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v15, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v5, v6

    iget-object v6, v0, LV2/z0;->M:Ljava/lang/String;

    invoke-virtual {v15, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v5, v7

    iget-object v7, v0, LV2/z0;->N:LJ2/g;

    invoke-virtual {v15, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v5, v9

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    iget-object v12, v0, LV2/z0;->P:Lv0/Y;

    if-nez v5, :cond_c

    if-ne v9, v10, :cond_d

    :cond_c
    new-instance v9, LR2/s;

    move-object/from16 v16, v9

    move-object/from16 v17, v7

    move-object/from16 v18, v2

    move-object/from16 v19, v1

    move-object/from16 v20, v6

    move-object/from16 v21, v3

    move-object/from16 v23, v14

    move-object/from16 v24, v12

    invoke-direct/range {v16 .. v24}, LR2/s;-><init>(LJ2/g;LU4/w;Landroid/content/Context;Ljava/lang/String;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V

    invoke-virtual {v15, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_d
    move-object v1, v9

    check-cast v1, LK4/a;

    const/4 v6, 0x6

    const/4 v7, 0x0

    const-string v2, "send"

    move v3, v4

    move-object v4, v1

    move-object v5, v15

    invoke-static/range {v2 .. v7}, LV2/S0;->a(Ljava/lang/String;ZLK4/a;Lv0/r;II)V

    invoke-interface {v14}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v28, 0xd

    if-lez v1, :cond_e

    const v1, 0x1ade1ec2

    invoke-virtual {v15, v1}, Lv0/r;->Z(I)V

    invoke-interface {v14}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    invoke-static/range {v28 .. v28}, LO3/D;->b(I)J

    move-result-wide v6

    sget-wide v4, LO2/a;->j:J

    const/16 v22, 0x0

    const/16 v24, 0xc00

    const/4 v3, 0x0

    const/4 v1, 0x0

    move/from16 v29, v8

    move-object v8, v1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v1, 0x6

    const-wide/16 v16, 0x0

    move-object v14, v11

    move-object/from16 v30, v12

    move-object/from16 v36, v26

    move-wide/from16 v11, v16

    const/16 v16, 0x0

    move v1, v13

    move-object/from16 v13, v16

    move-object/from16 v38, v14

    move-object/from16 v14, v16

    const-wide/16 v16, 0x0

    move-object/from16 p2, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v25, 0x0

    const v26, 0x1fff2

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v4, p2

    const/4 v2, 0x0

    :goto_9
    invoke-virtual {v4, v2}, Lv0/r;->p(Z)V

    const/4 v5, 0x1

    goto :goto_a

    :cond_e
    move/from16 v29, v8

    move-object/from16 v38, v11

    move-object/from16 v30, v12

    move v1, v13

    move-object v4, v15

    move-object/from16 v36, v26

    const/4 v2, 0x0

    const v3, 0x1a64f362

    invoke-virtual {v4, v3}, Lv0/r;->Z(I)V

    goto :goto_9

    :goto_a
    invoke-virtual {v4, v5}, Lv0/r;->p(Z)V

    sget-object v22, LO2/b;->f:Lr1/N;

    sget-wide v31, LO2/a;->i:J

    const/16 v21, 0x0

    const/16 v24, 0x6

    const-string v2, "your messages"

    const/4 v3, 0x0

    const-wide/16 v6, 0x0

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

    const/16 v25, 0x0

    const v26, 0xfffa

    move-object/from16 p2, v4

    move-wide/from16 v4, v31

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-interface/range {v30 .. v30}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-eqz v2, :cond_f

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_10

    :cond_f
    move-object/from16 v6, p2

    const/4 v7, 0x1

    goto/16 :goto_f

    :cond_10
    const v3, 0x242c8616

    move-object/from16 v6, p2

    invoke-virtual {v6, v3}, Lv0/r;->Z(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v27

    :goto_b
    invoke-interface/range {v27 .. v27}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_15

    invoke-interface/range {v27 .. v27}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, LV2/T0;

    const/high16 v2, 0x3f800000    # 1.0f

    move-object/from16 v4, v38

    invoke-static {v4, v2}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    const/16 v5, 0x14

    int-to-float v3, v5

    invoke-static {v3}, Le0/g;->b(F)Le0/f;

    move-result-object v3

    invoke-static {v2, v3}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    sget-wide v8, LV2/S0;->a:J

    sget-object v3, LO0/q;->a:LO0/L;

    invoke-static {v2, v8, v9, v3}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    invoke-static {v2, v1}, Landroidx/compose/foundation/layout/b;->h(LH0/q;F)LH0/q;

    move-result-object v2

    const/16 v3, 0x8

    int-to-float v3, v3

    invoke-static {v3}, LY/i;->g(F)LY/g;

    move-result-object v3

    move-object/from16 v15, v36

    const/4 v14, 0x6

    invoke-static {v3, v15, v6, v14}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v3

    iget-wide v8, v6, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual {v6}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v2, v6}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v10, Lg1/k;->f:Lg1/j;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v10, Lg1/j;->b:Lg1/i;

    invoke-virtual {v6}, Lv0/r;->d0()V

    iget-boolean v11, v6, Lv0/r;->S:Z

    if-eqz v11, :cond_11

    invoke-virtual {v6, v10}, Lv0/r;->k(LK4/a;)V

    goto :goto_c

    :cond_11
    invoke-virtual {v6}, Lv0/r;->n0()V

    :goto_c
    sget-object v10, Lg1/j;->f:Lg1/h;

    invoke-static {v10, v3, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v9, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->g:Lg1/h;

    iget-boolean v9, v6, Lv0/r;->S:Z

    if-nez v9, :cond_12

    invoke-virtual {v6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_13

    :cond_12
    invoke-static {v8, v6, v8, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_13
    sget-object v3, Lg1/j;->d:Lg1/h;

    invoke-static {v3, v2, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-object v2, v7, LV2/T0;->g:Ljava/lang/String;

    const/16 v13, 0x10

    invoke-static {v13, v2}, LS4/j;->x(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x54

    const/16 v8, 0x20

    invoke-static {v2, v3, v8}, LS4/q;->g(Ljava/lang/String;CC)Ljava/lang/String;

    move-result-object v2

    invoke-static/range {v29 .. v29}, LO3/D;->b(I)J

    move-result-wide v31

    sget-wide v33, LO2/a;->j:J

    const/16 v22, 0x0

    const/16 v24, 0xc00

    const/4 v3, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/16 v16, 0x0

    move/from16 v30, v13

    move-object/from16 v13, v16

    move/from16 v35, v14

    move-object/from16 v14, v16

    const-wide/16 v16, 0x0

    move-object/from16 v36, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v25, 0x0

    const v26, 0x1fff2

    move-object/from16 v37, v4

    move/from16 v38, v5

    move-wide/from16 v4, v33

    move-object/from16 p1, v6

    move-object/from16 v40, v7

    move-wide/from16 v6, v31

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/16 v31, 0xf

    invoke-static/range {v31 .. v31}, LO3/D;->b(I)J

    move-result-wide v6

    const/16 v32, 0x15

    invoke-static/range {v32 .. v32}, LO3/D;->b(I)J

    move-result-wide v15

    sget-wide v4, LO2/a;->i:J

    move-object/from16 v14, v40

    iget-object v2, v14, LV2/T0;->d:Ljava/lang/String;

    const/16 v22, 0x0

    const/16 v24, 0xc00

    const/4 v3, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/16 v17, 0x0

    move-object/from16 v41, v14

    move-object/from16 v14, v17

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v25, 0x6

    const v26, 0x1fbf2

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v2, v41

    iget-object v6, v2, LV2/T0;->e:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_14

    const v2, 0x582b1471

    move-object/from16 v7, p1

    invoke-virtual {v7, v2}, Lv0/r;->Z(I)V

    invoke-static/range {v29 .. v29}, LO3/D;->b(I)J

    move-result-wide v33

    sget-wide v4, LO2/a;->g:J

    const/16 v22, 0x0

    const/16 v24, 0xc06

    const-string v2, "answer"

    const/4 v3, 0x0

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

    const v26, 0x1fff2

    move-object/from16 v39, v6

    move-object/from16 p1, v7

    move-wide/from16 v6, v33

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-static/range {v31 .. v31}, LO3/D;->b(I)J

    move-result-wide v6

    invoke-static/range {v32 .. v32}, LO3/D;->b(I)J

    move-result-wide v15

    sget-wide v4, LO0/u;->c:J

    const/16 v22, 0x0

    const/16 v24, 0xd80

    const/4 v3, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v25, 0x6

    const v26, 0x1fbf2

    move-object/from16 v2, v39

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v6, p1

    const/4 v2, 0x0

    invoke-virtual {v6, v2}, Lv0/r;->p(Z)V

    const/4 v2, 0x0

    :goto_d
    const/4 v7, 0x1

    goto :goto_e

    :cond_14
    move-object/from16 v6, p1

    const v2, 0x582f18e4

    invoke-virtual {v6, v2}, Lv0/r;->Z(I)V

    invoke-static/range {v28 .. v28}, LO3/D;->b(I)J

    move-result-wide v31

    const/16 v22, 0x0

    const/16 v24, 0xc06

    const-string v2, "waiting for an answer"

    const/4 v3, 0x0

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

    const v26, 0x1fff2

    move-wide/from16 v4, v33

    move-object/from16 p1, v6

    move-wide/from16 v6, v31

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v6, p1

    const/4 v2, 0x0

    invoke-virtual {v6, v2}, Lv0/r;->p(Z)V

    goto :goto_d

    :goto_e
    invoke-virtual {v6, v7}, Lv0/r;->p(Z)V

    move-object/from16 v38, v37

    goto/16 :goto_b

    :cond_15
    const/4 v2, 0x0

    const/4 v7, 0x1

    invoke-virtual {v6, v2}, Lv0/r;->p(Z)V

    move-object v1, v6

    const/4 v2, 0x0

    goto :goto_10

    :goto_f
    const v1, 0x242a8b8d

    invoke-virtual {v6, v1}, Lv0/r;->Z(I)V

    invoke-static/range {v27 .. v27}, LO3/D;->b(I)J

    move-result-wide v27

    sget-wide v4, LO2/a;->j:J

    const/16 v22, 0x0

    const/16 v24, 0xc06

    const-string v2, "no messages yet"

    const/4 v3, 0x0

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

    const v26, 0x1fff2

    move-object v1, v6

    move-wide/from16 v6, v27

    move-object/from16 v23, v1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    :goto_10
    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    goto/16 :goto_2

    :goto_11
    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    goto :goto_12

    :cond_16
    move-object v1, v15

    invoke-virtual {v1}, Lv0/r;->U()V

    :goto_12
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
