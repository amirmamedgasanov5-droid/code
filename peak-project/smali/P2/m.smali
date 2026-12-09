.class public final synthetic LP2/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LP2/F;

.field public final synthetic K:I

.field public final synthetic L:LK4/c;


# direct methods
.method public synthetic constructor <init>(ILP2/F;ILK4/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, LP2/m;->I:I

    iput-object p2, p0, LP2/m;->J:LP2/F;

    iput p3, p0, LP2/m;->K:I

    iput-object p4, p0, LP2/m;->L:LK4/c;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 31

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, LL2/f;

    move-object/from16 v4, p2

    check-cast v4, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-string v3, "$this$FigmaFrame"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v3, v2, 0x6

    if-nez v3, :cond_1

    invoke-virtual {v4, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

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

    const/16 v5, 0x12

    const/4 v6, 0x1

    if-eq v3, v5, :cond_2

    move v3, v6

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    and-int/2addr v2, v6

    invoke-virtual {v4, v2, v3}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_4

    sget-object v2, LP2/G;->L:LE4/b;

    iget v3, v0, LP2/m;->I:I

    invoke-virtual {v2, v3}, LE4/b;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, LP2/G;

    iget-object v15, v0, LP2/m;->J:LP2/F;

    sget-object v22, LO2/b;->b:Lr1/N;

    sget-wide v27, LO2/a;->i:J

    sget-object v2, LH0/n;->a:LH0/n;

    const/16 v3, 0x10

    int-to-float v3, v3

    const/16 v6, 0x3c

    int-to-float v6, v6

    iget v7, v1, LL2/f;->b:F

    add-float/2addr v6, v7

    invoke-static {v2, v3, v6}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v3

    const/16 v21, 0x0

    const/16 v24, 0x0

    iget-object v2, v15, LP2/F;->b:Ljava/lang/String;

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v16, 0x0

    move-object/from16 v29, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v25, 0x0

    const v26, 0xfff8

    move-object/from16 p1, v4

    move-object/from16 v30, v5

    move-wide/from16 v4, v27

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    iget v2, v0, LP2/m;->K:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object v3, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-ne v4, v5, :cond_3

    new-instance v4, LN2/p;

    const/16 v5, 0xb

    invoke-direct {v4, v5}, LN2/p;-><init>(I)V

    move-object/from16 v9, p1

    invoke-virtual {v9, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    move-object/from16 v9, p1

    :goto_2
    check-cast v4, LK4/c;

    new-instance v5, LP2/o;

    iget-object v6, v0, LP2/m;->L:LK4/c;

    move-object/from16 v8, v29

    move-object/from16 v7, v30

    invoke-direct {v5, v1, v8, v7, v6}, LP2/o;-><init>(LL2/f;LP2/F;LP2/G;LK4/c;)V

    const v1, 0x6337a10d

    invoke-static {v1, v5, v9}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v8

    const-string v6, "detailPage"

    const/4 v7, 0x0

    const/4 v5, 0x0

    const v10, 0x1861b0

    const/16 v11, 0x28

    invoke-static/range {v2 .. v11}, Landroidx/compose/animation/a;->b(Ljava/lang/Object;LH0/q;LK4/c;LH0/d;Ljava/lang/String;LK4/c;LD0/g;Lv0/r;II)V

    goto :goto_3

    :cond_4
    move-object v9, v4

    invoke-virtual {v9}, Lv0/r;->U()V

    :goto_3
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
