.class public final synthetic LT2/v;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:LD1/c;

.field public final synthetic J:Ljava/util/ArrayList;

.field public final synthetic K:Z

.field public final synthetic L:I

.field public final synthetic M:Lv0/d0;

.field public final synthetic N:LK4/a;

.field public final synthetic O:LL2/j;

.field public final synthetic P:Ljava/util/List;

.field public final synthetic Q:LR/c;

.field public final synthetic R:J

.field public final synthetic S:LK4/c;


# direct methods
.method public synthetic constructor <init>(LD1/c;Ljava/util/ArrayList;ZILv0/d0;LK4/a;LL2/j;Ljava/util/List;LR/c;JLK4/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LT2/v;->I:LD1/c;

    iput-object p2, p0, LT2/v;->J:Ljava/util/ArrayList;

    iput-boolean p3, p0, LT2/v;->K:Z

    iput p4, p0, LT2/v;->L:I

    iput-object p5, p0, LT2/v;->M:Lv0/d0;

    iput-object p6, p0, LT2/v;->N:LK4/a;

    iput-object p7, p0, LT2/v;->O:LL2/j;

    iput-object p8, p0, LT2/v;->P:Ljava/util/List;

    iput-object p9, p0, LT2/v;->Q:LR/c;

    iput-wide p10, p0, LT2/v;->R:J

    iput-object p12, p0, LT2/v;->S:LK4/c;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, LY/q;

    move-object/from16 v8, p2

    check-cast v8, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-string v3, "$this$BoxWithConstraints"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v3, v2, 0x6

    if-nez v3, :cond_1

    invoke-virtual {v8, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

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

    const/16 v6, 0x12

    const/4 v7, 0x1

    if-eq v3, v6, :cond_2

    move v3, v7

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    and-int/2addr v2, v7

    invoke-virtual {v8, v2, v3}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v1}, LY/q;->b()F

    move-result v2

    iget-object v13, v0, LT2/v;->I:LD1/c;

    invoke-interface {v13, v2}, LD1/c;->o0(F)F

    move-result v2

    invoke-interface {v1}, LY/q;->a()F

    move-result v1

    invoke-interface {v13, v1}, LD1/c;->o0(F)F

    move-result v1

    sget-object v3, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    iget-boolean v6, v0, LT2/v;->K:Z

    invoke-virtual {v8, v6}, Lv0/r;->g(Z)Z

    move-result v10

    iget v12, v0, LT2/v;->L:I

    invoke-virtual {v8, v12}, Lv0/r;->d(I)Z

    move-result v11

    or-int/2addr v10, v11

    iget-object v11, v0, LT2/v;->M:Lv0/d0;

    invoke-virtual {v8, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v10, v14

    iget-object v15, v0, LT2/v;->N:LK4/a;

    invoke-virtual {v8, v15}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v10, v14

    iget-object v14, v0, LT2/v;->O:LL2/j;

    invoke-virtual {v8, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    or-int v10, v10, v16

    invoke-virtual {v8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    sget-object v4, Lv0/n;->a:Lv0/U;

    if-nez v10, :cond_3

    if-ne v7, v4, :cond_4

    :cond_3
    new-instance v7, LT2/I;

    move-object v10, v14

    move-object v14, v7

    move-object/from16 v16, v15

    move v15, v6

    move-object/from16 v17, v10

    move/from16 v18, v12

    move-object/from16 v19, v11

    invoke-direct/range {v14 .. v19}, LT2/I;-><init>(ZLK4/a;LL2/j;ILv0/d0;)V

    invoke-virtual {v8, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    check-cast v7, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    iget-object v10, v0, LT2/v;->J:Ljava/util/ArrayList;

    invoke-static {v3, v10, v7}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v3

    invoke-virtual {v8, v6}, Lv0/r;->g(Z)Z

    move-result v7

    invoke-virtual {v8, v12}, Lv0/r;->d(I)Z

    move-result v14

    or-int/2addr v7, v14

    invoke-virtual {v8, v1}, Lv0/r;->c(F)Z

    move-result v14

    or-int/2addr v7, v14

    iget-object v15, v0, LT2/v;->P:Ljava/util/List;

    invoke-virtual {v8, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v7, v14

    invoke-virtual {v8, v2}, Lv0/r;->c(F)Z

    move-result v14

    or-int/2addr v7, v14

    iget-object v14, v0, LT2/v;->Q:LR/c;

    invoke-virtual {v8, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    or-int v7, v7, v16

    move-object/from16 v24, v10

    iget-wide v9, v0, LT2/v;->R:J

    invoke-virtual {v8, v9, v10}, Lv0/r;->e(J)Z

    move-result v16

    or-int v7, v7, v16

    invoke-virtual {v8, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v16

    or-int v7, v7, v16

    invoke-virtual {v8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v7, :cond_6

    if-ne v5, v4, :cond_5

    goto :goto_2

    :cond_5
    move-object v7, v15

    goto :goto_3

    :cond_6
    :goto_2
    new-instance v5, LT2/x;

    move-object v4, v14

    move-object v14, v5

    move-object v7, v15

    move v15, v6

    move/from16 v16, v12

    move-object/from16 v17, v4

    move-wide/from16 v18, v9

    move/from16 v20, v1

    move-object/from16 v21, v7

    move/from16 v22, v2

    move-object/from16 v23, v11

    invoke-direct/range {v14 .. v23}, LT2/x;-><init>(ZILR/c;JFLjava/util/List;FLv0/d0;)V

    invoke-virtual {v8, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_3
    check-cast v5, LK4/c;

    const/4 v4, 0x0

    invoke-static {v4, v3, v5, v8}, LO3/I3;->a(ILH0/q;LK4/c;Lv0/r;)V

    invoke-virtual {v11}, Lv0/d0;->h()I

    move-result v3

    move-object/from16 v4, v24

    invoke-static {v3, v4}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LT2/O;

    if-eqz v3, :cond_7

    const/4 v5, 0x1

    goto :goto_4

    :cond_7
    const/4 v5, 0x0

    :goto_4
    const/16 v6, 0x8c

    const/4 v9, 0x0

    const/4 v10, 0x6

    const/4 v14, 0x0

    invoke-static {v6, v14, v9, v10}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v6

    const/4 v14, 0x2

    invoke-static {v6, v14}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v6

    const v14, 0x3f4ccccd    # 0.8f

    const/high16 v15, 0x43fa0000    # 500.0f

    const/4 v10, 0x4

    invoke-static {v14, v15, v9, v10}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v10

    sget-wide v14, LO0/T;->b:J

    const v9, 0x3f59999a    # 0.85f

    invoke-static {v9, v14, v15, v10}, LQ/K;->e(FJLR/z;)LQ/P;

    move-result-object v9

    invoke-virtual {v6, v9}, LQ/P;->a(LQ/P;)LQ/P;

    move-result-object v6

    const/16 v9, 0x64

    move-object/from16 v24, v4

    const/4 v10, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x6

    invoke-static {v9, v10, v14, v15}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v4

    move-object/from16 v16, v11

    const/4 v11, 0x2

    invoke-static {v4, v11}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v4

    invoke-static {v9, v10, v14, v15}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v9

    const v10, 0x3f666666    # 0.9f

    invoke-static {v9, v10}, LQ/K;->f(LR/D0;F)LQ/Q;

    move-result-object v9

    invoke-virtual {v4, v9}, LQ/Q;->a(LQ/Q;)LQ/Q;

    move-result-object v9

    new-instance v4, LT2/y;

    iget-object v15, v0, LT2/v;->S:LK4/c;

    move-object/from16 v14, v24

    move-object v10, v4

    move-object v11, v3

    move v3, v12

    move-object v12, v14

    move v14, v2

    move-object v2, v15

    move-object/from16 v15, v16

    move/from16 v16, v3

    move/from16 v17, v1

    move-object/from16 v18, v7

    move-object/from16 v19, v2

    invoke-direct/range {v10 .. v19}, LT2/y;-><init>(LT2/O;Ljava/util/ArrayList;LD1/c;FLv0/d0;IFLjava/util/List;LK4/c;)V

    const v1, -0x671616b

    invoke-static {v1, v4, v8}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v7

    const/4 v3, 0x0

    const/4 v1, 0x0

    const v10, 0x30d80

    const/16 v11, 0x12

    move v2, v5

    move-object v4, v6

    move-object v5, v9

    move-object v6, v1

    move v9, v10

    move v10, v11

    invoke-static/range {v2 .. v10}, Landroidx/compose/animation/b;->c(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;II)V

    goto :goto_5

    :cond_8
    invoke-virtual {v8}, Lv0/r;->U()V

    :goto_5
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
