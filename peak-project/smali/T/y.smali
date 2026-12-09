.class public final synthetic LT/y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:J

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/io/Serializable;

.field public final synthetic M:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(J[FLkotlin/jvm/internal/s;Lkotlin/jvm/internal/r;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, LT/y;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, LT/y;->J:J

    iput-object p3, p0, LT/y;->K:Ljava/lang/Object;

    iput-object p4, p0, LT/y;->L:Ljava/io/Serializable;

    iput-object p5, p0, LT/y;->M:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(LN0/c;Lkotlin/jvm/internal/u;JLO0/n;)V
    .locals 1

    .line 2
    const/4 v0, 0x0

    iput v0, p0, LT/y;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LT/y;->K:Ljava/lang/Object;

    iput-object p2, p0, LT/y;->L:Ljava/io/Serializable;

    iput-wide p3, p0, LT/y;->J:J

    iput-object p5, p0, LT/y;->M:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 26

    move-object/from16 v1, p0

    iget v0, v1, LT/y;->I:I

    packed-switch v0, :pswitch_data_0

    move-object/from16 v0, p1

    check-cast v0, Lr1/q;

    iget v2, v0, Lr1/q;->b:I

    iget-wide v3, v1, LT/y;->J:J

    invoke-static {v3, v4}, Lr1/M;->f(J)I

    move-result v5

    if-le v2, v5, :cond_0

    iget v2, v0, Lr1/q;->b:I

    goto :goto_0

    :cond_0
    invoke-static {v3, v4}, Lr1/M;->f(J)I

    move-result v2

    :goto_0
    invoke-static {v3, v4}, Lr1/M;->e(J)I

    move-result v5

    iget v6, v0, Lr1/q;->c:I

    if-ge v6, v5, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {v3, v4}, Lr1/M;->e(J)I

    move-result v6

    :goto_1
    invoke-virtual {v0, v2}, Lr1/q;->d(I)I

    move-result v2

    invoke-virtual {v0, v6}, Lr1/q;->d(I)I

    move-result v3

    invoke-static {v2, v3}, Lr1/D;->b(II)J

    move-result-wide v2

    iget-object v4, v1, LT/y;->L:Ljava/io/Serializable;

    check-cast v4, Lkotlin/jvm/internal/s;

    iget v5, v4, Lkotlin/jvm/internal/s;->I:I

    iget-object v0, v0, Lr1/q;->a:Lr1/a;

    invoke-static {v2, v3}, Lr1/M;->f(J)I

    move-result v6

    invoke-static {v2, v3}, Lr1/M;->e(J)I

    move-result v7

    iget-object v8, v0, Lr1/a;->d:Ls1/j;

    iget-object v9, v8, Ls1/j;->g:Landroid/text/Layout;

    invoke-virtual {v9}, Landroid/text/Layout;->getText()Ljava/lang/CharSequence;

    move-result-object v10

    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v10

    if-ltz v6, :cond_2

    goto :goto_2

    :cond_2
    const-string v11, "startOffset must be > 0"

    invoke-static {v11}, Lx1/a;->a(Ljava/lang/String;)V

    :goto_2
    if-ge v6, v10, :cond_3

    goto :goto_3

    :cond_3
    const-string v11, "startOffset must be less than text length"

    invoke-static {v11}, Lx1/a;->a(Ljava/lang/String;)V

    :goto_3
    if-le v7, v6, :cond_4

    goto :goto_4

    :cond_4
    const-string v11, "endOffset must be greater than startOffset"

    invoke-static {v11}, Lx1/a;->a(Ljava/lang/String;)V

    :goto_4
    if-gt v7, v10, :cond_5

    goto :goto_5

    :cond_5
    const-string v10, "endOffset must be smaller or equal to text length"

    invoke-static {v10}, Lx1/a;->a(Ljava/lang/String;)V

    :goto_5
    sub-int v10, v7, v6

    mul-int/lit8 v10, v10, 0x4

    iget-object v11, v1, LT/y;->K:Ljava/lang/Object;

    check-cast v11, [F

    array-length v12, v11

    sub-int/2addr v12, v5

    if-lt v12, v10, :cond_6

    goto :goto_6

    :cond_6
    const-string v10, "array.size - arrayStart must be greater or equal than (endOffset - startOffset) * 4"

    invoke-static {v10}, Lx1/a;->a(Ljava/lang/String;)V

    :goto_6
    invoke-virtual {v9, v6}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v10

    add-int/lit8 v12, v7, -0x1

    invoke-virtual {v9, v12}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v12

    new-instance v13, Ln1/j;

    invoke-direct {v13, v8}, Ln1/j;-><init>(Ls1/j;)V

    if-gt v10, v12, :cond_c

    :goto_7
    invoke-virtual {v9, v10}, Landroid/text/Layout;->getLineStart(I)I

    move-result v14

    invoke-virtual {v8, v10}, Ls1/j;->f(I)I

    move-result v15

    invoke-static {v6, v14}, Ljava/lang/Math;->max(II)I

    move-result v14

    invoke-static {v7, v15}, Ljava/lang/Math;->min(II)I

    move-result v15

    invoke-virtual {v8, v10}, Ls1/j;->g(I)F

    move-result v16

    invoke-virtual {v8, v10}, Ls1/j;->e(I)F

    move-result v17

    move/from16 p1, v5

    invoke-virtual {v9, v10}, Landroid/text/Layout;->getParagraphDirection(I)I

    move-result v5

    move/from16 v18, v6

    const/4 v6, 0x1

    move/from16 v19, v7

    const/4 v7, 0x0

    if-ne v5, v6, :cond_7

    move v5, v6

    goto :goto_8

    :cond_7
    move v5, v7

    :goto_8
    move v6, v14

    move/from16 v14, p1

    :goto_9
    if-ge v6, v15, :cond_b

    invoke-virtual {v9, v6}, Landroid/text/Layout;->isRtlCharAt(I)Z

    move-result v20

    if-eqz v5, :cond_8

    if-nez v20, :cond_8

    move-object/from16 v21, v8

    const/4 v8, 0x1

    invoke-virtual {v13, v6, v7, v7, v8}, Ln1/j;->a(IZZZ)F

    move-result v20

    add-int/lit8 v7, v6, 0x1

    invoke-virtual {v13, v7, v8, v8, v8}, Ln1/j;->a(IZZZ)F

    move-result v7

    move v8, v7

    move-object/from16 v22, v9

    const/4 v7, 0x0

    const/4 v9, 0x1

    goto :goto_a

    :cond_8
    move-object/from16 v21, v8

    if-eqz v5, :cond_9

    if-eqz v20, :cond_9

    const/4 v7, 0x0

    invoke-virtual {v13, v6, v7, v7, v7}, Ln1/j;->a(IZZZ)F

    move-result v8

    move/from16 v20, v8

    add-int/lit8 v8, v6, 0x1

    move-object/from16 v22, v9

    const/4 v9, 0x1

    invoke-virtual {v13, v8, v9, v9, v7}, Ln1/j;->a(IZZZ)F

    move-result v8

    move/from16 v25, v20

    move/from16 v20, v8

    move/from16 v8, v25

    goto :goto_a

    :cond_9
    move-object/from16 v22, v9

    const/4 v7, 0x0

    const/4 v9, 0x1

    if-nez v5, :cond_a

    if-eqz v20, :cond_a

    invoke-virtual {v13, v6, v7, v7, v9}, Ln1/j;->a(IZZZ)F

    move-result v8

    add-int/lit8 v7, v6, 0x1

    invoke-virtual {v13, v7, v9, v9, v9}, Ln1/j;->a(IZZZ)F

    move-result v7

    move/from16 v20, v7

    const/4 v7, 0x0

    goto :goto_a

    :cond_a
    invoke-virtual {v13, v6, v7, v7, v7}, Ln1/j;->a(IZZZ)F

    move-result v20

    add-int/lit8 v8, v6, 0x1

    invoke-virtual {v13, v8, v9, v9, v7}, Ln1/j;->a(IZZZ)F

    move-result v8

    :goto_a
    aput v20, v11, v14

    add-int/lit8 v20, v14, 0x1

    aput v16, v11, v20

    add-int/lit8 v20, v14, 0x2

    aput v8, v11, v20

    add-int/lit8 v8, v14, 0x3

    aput v17, v11, v8

    add-int/lit8 v14, v14, 0x4

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v8, v21

    move-object/from16 v9, v22

    goto :goto_9

    :cond_b
    move-object/from16 v21, v8

    move-object/from16 v22, v9

    if-eq v10, v12, :cond_c

    add-int/lit8 v10, v10, 0x1

    move v5, v14

    move/from16 v6, v18

    move/from16 v7, v19

    move-object/from16 v8, v21

    move-object/from16 v9, v22

    goto/16 :goto_7

    :cond_c
    iget v5, v4, Lkotlin/jvm/internal/s;->I:I

    invoke-static {v2, v3}, Lr1/M;->d(J)I

    move-result v2

    mul-int/lit8 v2, v2, 0x4

    add-int/2addr v2, v5

    iget v3, v4, Lkotlin/jvm/internal/s;->I:I

    :goto_b
    iget-object v5, v1, LT/y;->M:Ljava/lang/Object;

    check-cast v5, Lkotlin/jvm/internal/r;

    if-ge v3, v2, :cond_d

    add-int/lit8 v6, v3, 0x1

    aget v7, v11, v6

    iget v5, v5, Lkotlin/jvm/internal/r;->I:F

    add-float/2addr v7, v5

    aput v7, v11, v6

    add-int/lit8 v6, v3, 0x3

    aget v7, v11, v6

    add-float/2addr v7, v5

    aput v7, v11, v6

    add-int/lit8 v3, v3, 0x4

    goto :goto_b

    :cond_d
    iput v2, v4, Lkotlin/jvm/internal/s;->I:I

    iget v2, v5, Lkotlin/jvm/internal/r;->I:F

    invoke-virtual {v0}, Lr1/a;->b()F

    move-result v0

    add-float/2addr v0, v2

    iput v0, v5, Lkotlin/jvm/internal/r;->I:F

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    iget-object v0, v1, LT/y;->L:Ljava/io/Serializable;

    check-cast v0, Lkotlin/jvm/internal/u;

    iget-wide v6, v1, LT/y;->J:J

    iget-object v2, v1, LT/y;->M:Ljava/lang/Object;

    move-object v13, v2

    check-cast v13, LO0/n;

    move-object/from16 v2, p1

    check-cast v2, Lg1/K;

    invoke-virtual {v2}, Lg1/K;->c()V

    iget-object v3, v1, LT/y;->K:Ljava/lang/Object;

    check-cast v3, LN0/c;

    iget-object v15, v2, Lg1/K;->I:LQ0/b;

    iget-object v4, v15, LQ0/b;->J:LB/d;

    iget-object v4, v4, LB/d;->J:Ljava/lang/Object;

    check-cast v4, LC/f;

    iget v14, v3, LN0/c;->a:F

    iget v12, v3, LN0/c;->b:F

    invoke-virtual {v4, v14, v12}, LC/f;->x(FF)V

    :try_start_0
    iget-object v0, v0, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, LO0/g;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    const/4 v0, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x37a

    const-wide/16 v4, 0x0

    move/from16 v23, v12

    move v12, v0

    move/from16 v24, v14

    move/from16 v14, v16

    move-object v1, v15

    move/from16 v15, v17

    :try_start_1
    invoke-static/range {v2 .. v15}, LQ0/d;->u0(LQ0/d;LO0/g;JJJJFLO0/n;II)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object v0, v1, LQ0/b;->J:LB/d;

    iget-object v0, v0, LB/d;->J:Ljava/lang/Object;

    check-cast v0, LC/f;

    move/from16 v2, v24

    neg-float v1, v2

    move/from16 v3, v23

    neg-float v2, v3

    invoke-virtual {v0, v1, v2}, LC/f;->x(FF)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :catchall_0
    move-exception v0

    move/from16 v3, v23

    move/from16 v2, v24

    goto :goto_c

    :catchall_1
    move-exception v0

    move v3, v12

    move v2, v14

    move-object v1, v15

    :goto_c
    iget-object v1, v1, LQ0/b;->J:LB/d;

    iget-object v1, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v1, LC/f;

    neg-float v2, v2

    neg-float v3, v3

    invoke-virtual {v1, v2, v3}, LC/f;->x(FF)V

    throw v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
