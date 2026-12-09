.class public final synthetic LP2/s;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:LP2/I;

.field public final synthetic J:LP2/F;

.field public final synthetic K:LD1/c;

.field public final synthetic L:I

.field public final synthetic M:F

.field public final synthetic N:Lv0/d0;

.field public final synthetic O:LR/c;

.field public final synthetic P:Lv0/Y;

.field public final synthetic Q:Lv0/Y;

.field public final synthetic R:F


# direct methods
.method public synthetic constructor <init>(LP2/I;LP2/F;LD1/c;IFLv0/d0;LR/c;Lv0/Y;Lv0/Y;F)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP2/s;->I:LP2/I;

    iput-object p2, p0, LP2/s;->J:LP2/F;

    iput-object p3, p0, LP2/s;->K:LD1/c;

    iput p4, p0, LP2/s;->L:I

    iput p5, p0, LP2/s;->M:F

    iput-object p6, p0, LP2/s;->N:Lv0/d0;

    iput-object p7, p0, LP2/s;->O:LR/c;

    iput-object p8, p0, LP2/s;->P:Lv0/Y;

    iput-object p9, p0, LP2/s;->Q:Lv0/Y;

    iput p10, p0, LP2/s;->R:F

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, LQ/x;

    move-object/from16 v15, p2

    check-cast v15, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    const-string v2, "$this$AnimatedVisibility"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, LP2/s;->I:LP2/I;

    if-nez v1, :cond_0

    iget-object v1, v0, LP2/s;->J:LP2/F;

    iget-object v1, v1, LP2/F;->c:Ljava/util/List;

    invoke-static {v1}, Ly4/l;->q(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LP2/I;

    :cond_0
    const/16 v2, 0x67

    int-to-float v2, v2

    iget-object v3, v0, LP2/s;->K:LD1/c;

    invoke-interface {v3, v2}, LD1/c;->A(F)I

    move-result v6

    const/16 v4, 0x3a

    int-to-float v12, v4

    invoke-interface {v3, v12}, LD1/c;->A(F)I

    move-result v10

    iget v4, v0, LP2/s;->L:I

    iget-object v5, v0, LP2/s;->N:Lv0/d0;

    const/4 v13, 0x0

    const/4 v14, 0x1

    if-le v4, v14, :cond_2

    iget v7, v0, LP2/s;->M:F

    invoke-interface {v3, v7}, LD1/c;->o0(F)F

    move-result v7

    invoke-virtual {v5}, Lv0/d0;->h()I

    move-result v8

    if-gez v8, :cond_1

    move v8, v13

    :cond_1
    int-to-float v8, v8

    mul-float/2addr v7, v8

    sub-int/2addr v4, v14

    int-to-float v4, v4

    div-float/2addr v7, v4

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    move v7, v4

    :goto_0
    const/16 v4, 0x10c

    int-to-float v4, v4

    invoke-interface {v3, v4}, LD1/c;->o0(F)F

    move-result v4

    invoke-virtual {v5}, Lv0/d0;->h()I

    move-result v5

    if-gez v5, :cond_3

    move v5, v13

    :cond_3
    iget-object v8, v0, LP2/s;->P:Lv0/Y;

    iget-object v9, v0, LP2/s;->Q:Lv0/Y;

    iget-object v11, v0, LP2/s;->O:LR/c;

    invoke-static {v11, v8, v9, v5}, LP2/E;->f(LR/c;Lv0/Y;Lv0/Y;I)F

    move-result v5

    const v8, 0x3f170a3d    # 0.59f

    mul-float/2addr v5, v8

    const v8, 0x3f6b851f    # 0.92f

    sub-float/2addr v8, v5

    mul-float/2addr v8, v4

    const/16 v4, 0x11

    int-to-float v4, v4

    invoke-interface {v3, v4}, LD1/c;->o0(F)F

    move-result v9

    iget v4, v0, LP2/s;->R:F

    invoke-interface {v3, v4}, LD1/c;->A(F)I

    move-result v3

    sub-int/2addr v3, v6

    sget-object v11, LH0/n;->a:LH0/n;

    invoke-virtual {v15, v7}, Lv0/r;->c(F)Z

    move-result v4

    invoke-virtual {v15, v6}, Lv0/r;->d(I)Z

    move-result v5

    or-int/2addr v4, v5

    invoke-virtual {v15, v3}, Lv0/r;->d(I)Z

    move-result v5

    or-int/2addr v4, v5

    invoke-virtual {v15, v8}, Lv0/r;->c(F)Z

    move-result v5

    or-int/2addr v4, v5

    invoke-virtual {v15, v9}, Lv0/r;->c(F)Z

    move-result v5

    or-int/2addr v4, v5

    invoke-virtual {v15, v10}, Lv0/r;->d(I)Z

    move-result v5

    or-int/2addr v4, v5

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_5

    sget-object v4, Lv0/n;->a:Lv0/U;

    if-ne v5, v4, :cond_4

    goto :goto_1

    :cond_4
    move-object v3, v11

    goto :goto_2

    :cond_5
    :goto_1
    new-instance v5, LP2/u;

    const/16 v16, 0x0

    move-object v4, v5

    move-object v14, v5

    move v5, v7

    move v7, v3

    move-object v3, v11

    move/from16 v11, v16

    invoke-direct/range {v4 .. v11}, LP2/u;-><init>(FIIFFII)V

    invoke-virtual {v15, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v5, v14

    :goto_2
    check-cast v5, LK4/c;

    invoke-static {v3, v5}, Landroidx/compose/foundation/layout/b;->d(LH0/q;LK4/c;)LH0/q;

    move-result-object v3

    invoke-static {v3, v2, v12}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v2

    const/16 v3, 0xc

    int-to-float v3, v3

    invoke-static {v3}, Le0/g;->b(F)Le0/f;

    move-result-object v4

    invoke-static {v2, v4}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    const-wide v4, 0xff3a3a3cL

    invoke-static {v4, v5}, LO0/q;->d(J)J

    move-result-wide v4

    const v6, 0x3f3851ec    # 0.72f

    invoke-static {v4, v5, v6}, LO0/u;->b(JF)J

    move-result-wide v4

    sget-object v6, LO0/q;->a:LO0/L;

    invoke-static {v2, v4, v5, v6}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    double-to-float v4, v4

    sget-wide v5, LO0/u;->c:J

    const v7, 0x3df5c28f    # 0.12f

    invoke-static {v5, v6, v7}, LO0/u;->b(JF)J

    move-result-wide v5

    invoke-static {v3}, Le0/g;->b(F)Le0/f;

    move-result-object v3

    invoke-static {v2, v4, v5, v6, v3}, LO3/H3;->a(LH0/q;FJLO0/P;)LH0/q;

    move-result-object v2

    const/16 v3, 0xa

    int-to-float v3, v3

    const/16 v4, 0x8

    int-to-float v4, v4

    invoke-static {v2, v3, v4}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v2

    sget-object v3, LY/i;->c:LY/d;

    sget-object v4, LH0/c;->U:LH0/f;

    invoke-static {v3, v4, v15, v13}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v3

    iget-wide v4, v15, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual {v15}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v2, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lg1/j;->b:Lg1/i;

    invoke-virtual {v15}, Lv0/r;->d0()V

    iget-boolean v7, v15, Lv0/r;->S:Z

    if-eqz v7, :cond_6

    invoke-virtual {v15, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_3

    :cond_6
    invoke-virtual {v15}, Lv0/r;->n0()V

    :goto_3
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, v3, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v5, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->g:Lg1/h;

    iget-boolean v5, v15, Lv0/r;->S:Z

    if-nez v5, :cond_7

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    :cond_7
    invoke-static {v4, v15, v4, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_8
    sget-object v3, Lg1/j;->d:Lg1/h;

    invoke-static {v3, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v27, LO2/b;->m:Lr1/N;

    iget-wide v2, v1, LP2/I;->a:J

    invoke-static {v2, v3}, LP2/c;->c(J)Ljava/lang/String;

    move-result-object v2

    const-string v3, "date "

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-wide v28, LP2/E;->b:J

    move-wide/from16 v4, v28

    const/16 v21, 0x0

    const/16 v24, 0x180

    const/4 v3, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v16, 0x0

    move-object/from16 p1, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v25, 0x0

    const v26, 0xfffa

    move-object/from16 v22, v27

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v2, LJ2/e;->a:LJ2/e;

    iget v2, v1, LP2/I;->b:F

    invoke-static {v2}, LJ2/e;->b(F)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, LJ2/e;->c()Ljava/lang/String;

    move-result-object v3

    const-string v4, "weight "

    invoke-static {v4, v2, v3}, LA/f;->B(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v21, 0x0

    const/16 v24, 0x180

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

    move-wide/from16 v4, v28

    move-object/from16 v22, v27

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v1, v1, LP2/I;->c:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v4, 0x1

    invoke-static {v1, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    const-string v3, "%.3f"

    invoke-static {v2, v3, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "pts "

    const-string v3, " pts"

    invoke-static {v2, v1, v3}, LA/f;->B(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v21, 0x0

    const/16 v24, 0x180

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

    move v1, v4

    move-wide/from16 v4, v28

    move-object/from16 v22, v27

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v2, p1

    invoke-virtual {v2, v1}, Lv0/r;->p(Z)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
