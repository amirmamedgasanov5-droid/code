.class public final synthetic LV2/B;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LK4/a;


# direct methods
.method public synthetic constructor <init>(LK4/a;I)V
    .locals 0

    iput p2, p0, LV2/B;->I:I

    iput-object p1, p0, LV2/B;->J:LK4/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 27

    move-object/from16 v0, p0

    iget v1, v0, LV2/B;->I:I

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, LQ/x;

    move-object/from16 v15, p2

    check-cast v15, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    const-string v2, "$this$AnimatedVisibility"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, LH0/n;->a:LH0/n;

    const/16 v2, 0x14

    int-to-float v2, v2

    const/4 v3, 0x0

    const/4 v4, 0x2

    invoke-static {v2, v3, v4, v1}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v5

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v5, v6}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v5

    const/16 v6, 0x32

    int-to-float v6, v6

    invoke-static {v5, v6}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v5

    invoke-static {v2}, Le0/g;->b(F)Le0/f;

    move-result-object v2

    invoke-static {v5, v2}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    sget-wide v5, LO2/a;->f:J

    sget-object v7, LO0/q;->a:LO0/L;

    invoke-static {v2, v5, v6, v7}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    const/16 v5, 0x10

    int-to-float v5, v5

    invoke-static {v5, v3, v4, v2}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v2

    sget-object v3, LH0/c;->S:LH0/g;

    sget-object v4, LY/i;->e:LY/e;

    const/16 v5, 0x36

    invoke-static {v4, v3, v15, v5}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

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

    if-eqz v7, :cond_0

    invoke-virtual {v15, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v15}, Lv0/r;->n0()V

    :goto_0
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, v3, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v5, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->g:Lg1/h;

    iget-boolean v5, v15, Lv0/r;->S:Z

    if-nez v5, :cond_1

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    :cond_1
    invoke-static {v4, v15, v4, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_2
    sget-object v3, Lg1/j;->d:Lg1/h;

    invoke-static {v3, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v22, LO2/b;->g:Lr1/N;

    sget-wide v4, LX2/r1;->a:J

    const/16 v21, 0x0

    const/16 v24, 0x186

    const-string v2, "set is deleted"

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

    const/high16 v25, 0x180000

    const v26, 0xfffa

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v22, LO2/b;->f:Lr1/N;

    sget-wide v4, LO2/a;->d:J

    sget-object v2, LL2/g;->I:LL2/g;

    const/4 v3, 0x0

    iget-object v6, v0, LV2/B;->J:LK4/a;

    const/4 v15, 0x1

    invoke-static {v1, v3, v2, v6, v15}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v1

    const/16 v2, 0x8

    int-to-float v2, v2

    const/4 v3, 0x4

    int-to-float v3, v3

    invoke-static {v1, v3, v2}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v3

    const/16 v21, 0x0

    const/16 v24, 0x186

    const-string v2, "undo"

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v16, 0x0

    move v1, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/high16 v25, 0x180000

    const v26, 0xfff8

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v2, p1

    invoke-virtual {v2, v1}, Lv0/r;->p(Z)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, LQ/x;

    move-object/from16 v2, p2

    check-cast v2, Lv0/r;

    move-object/from16 v3, p3

    check-cast v3, Ljava/lang/Integer;

    const-string v3, "$this$AnimatedVisibility"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    sget-wide v3, LO0/u;->b:J

    const v5, 0x3f0ccccd    # 0.55f

    invoke-static {v3, v4, v5}, LO0/u;->b(JF)J

    move-result-wide v3

    sget-object v5, LO0/q;->a:LO0/L;

    invoke-static {v1, v3, v4, v5}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    sget-object v3, Lx4/n;->a:Lx4/n;

    iget-object v4, v0, LV2/B;->J:LK4/a;

    invoke-virtual {v2, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v5, :cond_3

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-ne v6, v5, :cond_4

    :cond_3
    new-instance v6, LT2/m;

    const/4 v5, 0x1

    invoke-direct {v6, v4, v5}, LT2/m;-><init>(LK4/a;I)V

    invoke-virtual {v2, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    check-cast v6, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v1, v3, v6}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v1

    const/4 v4, 0x0

    invoke-static {v1, v2, v4}, LY/l;->a(LH0/q;Lv0/r;I)V

    return-object v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
