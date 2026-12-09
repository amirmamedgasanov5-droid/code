.class public final Ls0/Z;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LH0/q;

.field public final synthetic J:LO0/P;

.field public final synthetic K:J

.field public final synthetic L:F

.field public final synthetic M:LW/i;

.field public final synthetic N:Z

.field public final synthetic O:LK4/a;

.field public final synthetic P:F

.field public final synthetic Q:LD0/g;


# direct methods
.method public constructor <init>(LH0/q;LO0/P;JFLW/i;ZLK4/a;FLD0/g;)V
    .locals 0

    iput-object p1, p0, Ls0/Z;->I:LH0/q;

    iput-object p2, p0, Ls0/Z;->J:LO0/P;

    iput-wide p3, p0, Ls0/Z;->K:J

    iput p5, p0, Ls0/Z;->L:F

    iput-object p6, p0, Ls0/Z;->M:LW/i;

    iput-boolean p7, p0, Ls0/Z;->N:Z

    iput-object p8, p0, Ls0/Z;->O:LK4/a;

    iput p9, p0, Ls0/Z;->P:F

    iput-object p10, p0, Ls0/Z;->Q:LD0/g;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 33

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, Lv0/r;

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    and-int/lit8 v2, v2, 0x3

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    invoke-virtual {v1}, Lv0/r;->D()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lv0/r;->U()V

    goto/16 :goto_4

    :cond_1
    :goto_0
    sget-object v2, Ls0/r;->a:Lv0/U0;

    sget-object v2, Landroidx/compose/material3/MinimumInteractiveModifier;->a:Landroidx/compose/material3/MinimumInteractiveModifier;

    iget-object v3, v0, Ls0/Z;->I:LH0/q;

    invoke-interface {v3, v2}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v2

    sget-object v3, Ls0/k;->a:Lv0/U0;

    invoke-virtual {v1, v3}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ls0/i;

    sget-object v4, Ls0/k;->b:Lv0/U0;

    invoke-virtual {v1, v4}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    iget-wide v5, v3, Ls0/i;->p:J

    iget-wide v7, v0, Ls0/Z;->K:J

    invoke-static {v7, v8, v5, v6}, LO0/u;->c(JJ)Z

    move-result v5

    const/4 v6, 0x0

    const/4 v9, 0x1

    if-eqz v5, :cond_3

    if-eqz v4, :cond_3

    int-to-float v4, v6

    iget v5, v0, Ls0/Z;->L:F

    invoke-static {v5, v4}, LD1/f;->a(FF)Z

    move-result v4

    iget-wide v7, v3, Ls0/i;->p:J

    if-eqz v4, :cond_2

    goto :goto_1

    :cond_2
    int-to-float v4, v9

    add-float/2addr v5, v4

    float-to-double v4, v5

    invoke-static {v4, v5}, Ljava/lang/Math;->log(D)D

    move-result-wide v4

    double-to-float v4, v4

    const/high16 v5, 0x40900000    # 4.5f

    mul-float/2addr v4, v5

    const/high16 v5, 0x40000000    # 2.0f

    add-float/2addr v4, v5

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v4, v5

    iget-wide v10, v3, Ls0/i;->t:J

    invoke-static {v10, v11, v4}, LO0/u;->b(JF)J

    move-result-wide v3

    invoke-static {v3, v4, v7, v8}, LO0/q;->m(JJ)J

    move-result-wide v3

    move-wide v7, v3

    :cond_3
    :goto_1
    sget-object v3, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v1, v3}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v3

    iget v4, v0, Ls0/Z;->P:F

    check-cast v3, LD1/c;

    invoke-interface {v3, v4}, LD1/c;->o0(F)F

    move-result v16

    const/4 v3, 0x0

    cmpl-float v4, v16, v3

    sget-object v5, LH0/n;->a:LH0/n;

    iget-object v10, v0, Ls0/Z;->J:LO0/P;

    if-lez v4, :cond_4

    sget-wide v21, LO0/T;->b:J

    sget-wide v28, LO0/C;->a:J

    const/16 v31, 0x3

    const/16 v32, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/high16 v20, 0x41000000    # 8.0f

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v30, 0x0

    move-object v4, v10

    move-object v10, v5

    move-object/from16 v23, v4

    move-wide/from16 v26, v28

    invoke-static/range {v10 .. v32}, Landroidx/compose/ui/graphics/a;->b(LH0/q;FFFFFFFFFFJLO0/P;ZLG0/a;JJIILO0/n;)LH0/q;

    move-result-object v10

    goto :goto_2

    :cond_4
    move-object v4, v10

    move-object v10, v5

    :goto_2
    invoke-interface {v2, v10}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v2

    invoke-interface {v2, v5}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v2

    invoke-static {v2, v7, v8, v4}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    invoke-static {v2, v4}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v10

    const/4 v2, 0x7

    invoke-static {v3, v1, v6, v2}, Ls0/x;->a(FLv0/r;II)LT/b0;

    move-result-object v12

    iget-boolean v13, v0, Ls0/Z;->N:Z

    const/16 v16, 0x18

    iget-object v11, v0, Ls0/Z;->M:LW/i;

    const/4 v14, 0x0

    iget-object v15, v0, Ls0/Z;->O:LK4/a;

    invoke-static/range {v10 .. v16}, Landroidx/compose/foundation/a;->c(LH0/q;LW/i;LT/b0;ZLo1/g;LK4/a;I)LH0/q;

    move-result-object v2

    sget-object v3, LH0/c;->I:LH0/h;

    invoke-static {v3, v9}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v3

    iget-wide v4, v1, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual {v1}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v2, v1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v7, Lg1/k;->f:Lg1/j;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lg1/j;->b:Lg1/i;

    invoke-virtual {v1}, Lv0/r;->d0()V

    iget-boolean v8, v1, Lv0/r;->S:Z

    if-eqz v8, :cond_5

    invoke-virtual {v1, v7}, Lv0/r;->k(LK4/a;)V

    goto :goto_3

    :cond_5
    invoke-virtual {v1}, Lv0/r;->n0()V

    :goto_3
    sget-object v7, Lg1/j;->f:Lg1/h;

    invoke-static {v7, v3, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v5, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->g:Lg1/h;

    iget-boolean v5, v1, Lv0/r;->S:Z

    if-nez v5, :cond_6

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v5, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    :cond_6
    invoke-static {v4, v1, v4, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_7
    sget-object v3, Lg1/j;->d:Lg1/h;

    invoke-static {v3, v2, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, v0, Ls0/Z;->Q:LD0/g;

    invoke-virtual {v3, v1, v2}, LD0/g;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1, v9}, Lv0/r;->p(Z)V

    :goto_4
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
