.class public final synthetic LT2/y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:LT2/O;

.field public final synthetic J:Ljava/util/ArrayList;

.field public final synthetic K:LD1/c;

.field public final synthetic L:F

.field public final synthetic M:Lv0/d0;

.field public final synthetic N:I

.field public final synthetic O:F

.field public final synthetic P:Ljava/util/List;

.field public final synthetic Q:LK4/c;


# direct methods
.method public synthetic constructor <init>(LT2/O;Ljava/util/ArrayList;LD1/c;FLv0/d0;IFLjava/util/List;LK4/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LT2/y;->I:LT2/O;

    iput-object p2, p0, LT2/y;->J:Ljava/util/ArrayList;

    iput-object p3, p0, LT2/y;->K:LD1/c;

    iput p4, p0, LT2/y;->L:F

    iput-object p5, p0, LT2/y;->M:Lv0/d0;

    iput p6, p0, LT2/y;->N:I

    iput p7, p0, LT2/y;->O:F

    iput-object p8, p0, LT2/y;->P:Ljava/util/List;

    iput-object p9, p0, LT2/y;->Q:LK4/c;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 29

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, LQ/x;

    move-object/from16 v4, p2

    check-cast v4, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    const-string v2, "$this$AnimatedVisibility"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, LT2/y;->I:LT2/O;

    if-nez v1, :cond_0

    iget-object v1, v0, LT2/y;->J:Ljava/util/ArrayList;

    invoke-static {v1}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LT2/O;

    if-nez v1, :cond_0

    goto/16 :goto_3

    :cond_0
    const/16 v2, 0x6c

    int-to-float v2, v2

    iget-object v3, v0, LT2/y;->K:LD1/c;

    invoke-interface {v3, v2}, LD1/c;->A(F)I

    move-result v7

    const/16 v2, 0x2e

    int-to-float v2, v2

    invoke-interface {v3, v2}, LD1/c;->A(F)I

    move-result v11

    iget-object v2, v0, LT2/y;->M:Lv0/d0;

    invoke-virtual {v2}, Lv0/d0;->h()I

    move-result v5

    const/4 v15, 0x0

    if-gez v5, :cond_1

    move v5, v15

    :cond_1
    iget v6, v0, LT2/y;->N:I

    iget v8, v0, LT2/y;->L:F

    invoke-static {v8, v6, v5}, LT2/J;->h(FII)F

    move-result v6

    invoke-virtual {v2}, Lv0/d0;->h()I

    move-result v2

    if-gez v2, :cond_2

    move v2, v15

    :cond_2
    iget v5, v0, LT2/y;->O:F

    iget-object v9, v0, LT2/y;->P:Ljava/util/List;

    invoke-static {v5, v9, v2}, LT2/J;->i(FLjava/util/List;I)F

    move-result v9

    invoke-static {v8}, LM4/a;->f(F)I

    move-result v2

    sub-int/2addr v2, v7

    if-gez v2, :cond_3

    move v8, v15

    goto :goto_0

    :cond_3
    move v8, v2

    :goto_0
    const/16 v2, 0xc

    int-to-float v2, v2

    invoke-interface {v3, v2}, LD1/c;->o0(F)F

    move-result v10

    sget-object v3, LH0/n;->a:LH0/n;

    invoke-virtual {v4, v6}, Lv0/r;->c(F)Z

    move-result v5

    invoke-virtual {v4, v7}, Lv0/r;->d(I)Z

    move-result v12

    or-int/2addr v5, v12

    invoke-virtual {v4, v8}, Lv0/r;->d(I)Z

    move-result v12

    or-int/2addr v5, v12

    invoke-virtual {v4, v9}, Lv0/r;->c(F)Z

    move-result v12

    or-int/2addr v5, v12

    invoke-virtual {v4, v10}, Lv0/r;->c(F)Z

    move-result v12

    or-int/2addr v5, v12

    invoke-virtual {v4, v11}, Lv0/r;->d(I)Z

    move-result v12

    or-int/2addr v5, v12

    invoke-virtual {v4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    if-nez v5, :cond_4

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-ne v12, v5, :cond_5

    :cond_4
    new-instance v13, LP2/u;

    const/4 v12, 0x1

    move-object v5, v13

    invoke-direct/range {v5 .. v12}, LP2/u;-><init>(FIIFFII)V

    invoke-virtual {v4, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v12, v13

    :cond_5
    check-cast v12, LK4/c;

    invoke-static {v3, v12}, Landroidx/compose/foundation/layout/b;->d(LH0/q;LK4/c;)LH0/q;

    move-result-object v3

    invoke-static {v2}, Le0/g;->b(F)Le0/f;

    move-result-object v5

    invoke-static {v3, v5}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v3

    const-wide v5, 0xff3a3a3cL

    invoke-static {v5, v6}, LO0/q;->d(J)J

    move-result-wide v5

    const v7, 0x3f59999a    # 0.85f

    invoke-static {v5, v6, v7}, LO0/u;->b(JF)J

    move-result-wide v5

    sget-object v7, LO0/q;->a:LO0/L;

    invoke-static {v3, v5, v6, v7}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v3

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    double-to-float v5, v5

    sget-wide v6, LO0/u;->c:J

    const v8, 0x3df5c28f    # 0.12f

    invoke-static {v6, v7, v8}, LO0/u;->b(JF)J

    move-result-wide v6

    invoke-static {v2}, Le0/g;->b(F)Le0/f;

    move-result-object v2

    invoke-static {v3, v5, v6, v7, v2}, LO3/H3;->a(LH0/q;FJLO0/P;)LH0/q;

    move-result-object v2

    const/16 v3, 0xa

    int-to-float v3, v3

    const/16 v5, 0x8

    int-to-float v5, v5

    invoke-static {v2, v3, v5}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v2

    sget-object v3, LY/i;->c:LY/d;

    sget-object v5, LH0/c;->U:LH0/f;

    invoke-static {v3, v5, v4, v15}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v3

    iget-wide v5, v4, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    invoke-virtual {v4}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    invoke-static {v2, v4}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v7, Lg1/k;->f:Lg1/j;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lg1/j;->b:Lg1/i;

    invoke-virtual {v4}, Lv0/r;->d0()V

    iget-boolean v8, v4, Lv0/r;->S:Z

    if-eqz v8, :cond_6

    invoke-virtual {v4, v7}, Lv0/r;->k(LK4/a;)V

    goto :goto_1

    :cond_6
    invoke-virtual {v4}, Lv0/r;->n0()V

    :goto_1
    sget-object v7, Lg1/j;->f:Lg1/h;

    invoke-static {v7, v3, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v6, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->g:Lg1/h;

    iget-boolean v6, v4, Lv0/r;->S:Z

    if-nez v6, :cond_7

    invoke-virtual {v4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_8

    :cond_7
    invoke-static {v5, v4, v5, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_8
    sget-object v3, Lg1/j;->d:Lg1/h;

    invoke-static {v3, v2, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const v2, 0xada19b3

    invoke-virtual {v4, v2}, Lv0/r;->Z(I)V

    iget-object v2, v0, LT2/y;->Q:LK4/c;

    invoke-interface {v2, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    sget-object v22, LO2/b;->m:Lr1/N;

    sget-wide v27, LO2/a;->j:J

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

    move v5, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x0

    const v25, 0x180d80

    const v26, 0xcffa

    move-object/from16 p1, v4

    move-wide/from16 v4, v27

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v4, p1

    const/4 v15, 0x0

    goto :goto_2

    :cond_9
    move-object v2, v4

    move v3, v15

    invoke-virtual {v2, v3}, Lv0/r;->p(Z)V

    const/4 v1, 0x1

    invoke-virtual {v2, v1}, Lv0/r;->p(Z)V

    :goto_3
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
