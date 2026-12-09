.class public final La0/o;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:I

.field public final b:Ljava/util/List;

.field public final c:Z

.field public final d:LH0/f;

.field public final e:LH0/g;

.field public final f:LD1/m;

.field public final g:Z

.field public final h:I

.field public final i:I

.field public final j:I

.field public final k:J

.field public final l:Ljava/lang/Object;

.field public final m:Ljava/lang/Object;

.field public final n:Landroidx/compose/foundation/lazy/layout/b;

.field public final o:J

.field public p:I

.field public final q:I

.field public final r:I

.field public final s:I

.field public t:Z

.field public u:I

.field public v:I

.field public w:I

.field public final x:[I


# direct methods
.method public constructor <init>(ILjava/util/List;ZLH0/f;LH0/g;LD1/m;ZIIIJLjava/lang/Object;Ljava/lang/Object;Landroidx/compose/foundation/lazy/layout/b;J)V
    .locals 10

    move-object v0, p0

    move-object v1, p2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move v2, p1

    iput v2, v0, La0/o;->a:I

    iput-object v1, v0, La0/o;->b:Ljava/util/List;

    move v2, p3

    iput-boolean v2, v0, La0/o;->c:Z

    move-object v2, p4

    iput-object v2, v0, La0/o;->d:LH0/f;

    move-object v2, p5

    iput-object v2, v0, La0/o;->e:LH0/g;

    move-object/from16 v2, p6

    iput-object v2, v0, La0/o;->f:LD1/m;

    move/from16 v2, p7

    iput-boolean v2, v0, La0/o;->g:Z

    move/from16 v2, p8

    iput v2, v0, La0/o;->h:I

    move/from16 v2, p9

    iput v2, v0, La0/o;->i:I

    move/from16 v2, p10

    iput v2, v0, La0/o;->j:I

    move-wide/from16 v2, p11

    iput-wide v2, v0, La0/o;->k:J

    move-object/from16 v2, p13

    iput-object v2, v0, La0/o;->l:Ljava/lang/Object;

    move-object/from16 v2, p14

    iput-object v2, v0, La0/o;->m:Ljava/lang/Object;

    move-object/from16 v2, p15

    iput-object v2, v0, La0/o;->n:Landroidx/compose/foundation/lazy/layout/b;

    move-wide/from16 v2, p16

    iput-wide v2, v0, La0/o;->o:J

    const/high16 v2, -0x80000000

    iput v2, v0, La0/o;->u:I

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    move v6, v5

    :goto_0
    if-ge v4, v2, :cond_2

    invoke-interface {p2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Le1/X;

    iget-boolean v8, v0, La0/o;->c:Z

    if-eqz v8, :cond_0

    iget v9, v7, Le1/X;->J:I

    goto :goto_1

    :cond_0
    iget v9, v7, Le1/X;->I:I

    :goto_1
    add-int/2addr v5, v9

    if-nez v8, :cond_1

    iget v7, v7, Le1/X;->J:I

    goto :goto_2

    :cond_1
    iget v7, v7, Le1/X;->I:I

    :goto_2
    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    iput v5, v0, La0/o;->q:I

    iget v1, v0, La0/o;->j:I

    add-int/2addr v5, v1

    if-gez v5, :cond_3

    goto :goto_3

    :cond_3
    move v3, v5

    :goto_3
    iput v3, v0, La0/o;->r:I

    iput v6, v0, La0/o;->s:I

    iget-object v1, v0, La0/o;->b:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    new-array v1, v1, [I

    iput-object v1, v0, La0/o;->x:[I

    return-void
.end method


# virtual methods
.method public final a(J)I
    .locals 2

    iget-boolean v0, p0, La0/o;->c:Z

    if-eqz v0, :cond_0

    const-wide v0, 0xffffffffL

    and-long/2addr p1, v0

    :goto_0
    long-to-int p1, p1

    goto :goto_1

    :cond_0
    const/16 v0, 0x20

    shr-long/2addr p1, v0

    goto :goto_0

    :goto_1
    return p1
.end method

.method public final b(I)J
    .locals 6

    const-wide v0, 0xffffffffL

    const/16 v2, 0x20

    if-nez p1, :cond_1

    iget-object v3, p0, La0/o;->b:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_1

    iget-boolean p1, p0, La0/o;->c:Z

    const/4 v3, 0x0

    if-eqz p1, :cond_0

    iget p1, p0, La0/o;->p:I

    int-to-long v3, v3

    :goto_0
    shl-long v2, v3, v2

    int-to-long v4, p1

    and-long/2addr v0, v4

    or-long/2addr v0, v2

    goto :goto_1

    :cond_0
    iget p1, p0, La0/o;->p:I

    int-to-long v4, p1

    shl-long/2addr v4, v2

    int-to-long v2, v3

    and-long/2addr v0, v2

    or-long/2addr v0, v4

    goto :goto_1

    :cond_1
    mul-int/lit8 p1, p1, 0x2

    iget-object v3, p0, La0/o;->x:[I

    aget v4, v3, p1

    add-int/lit8 p1, p1, 0x1

    aget p1, v3, p1

    int-to-long v3, v4

    goto :goto_0

    :goto_1
    return-wide v0
.end method

.method public final c(Le1/W;Z)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    iget v1, v0, La0/o;->u:I

    const/high16 v2, -0x80000000

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "position() should be called first"

    invoke-static {v1}, LX/a;->a(Ljava/lang/String;)V

    :goto_0
    iget-object v8, v0, La0/o;->b:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v9

    const/4 v1, 0x0

    move v10, v1

    :goto_1
    if-ge v10, v9, :cond_15

    invoke-interface {v8, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Le1/X;

    iget v1, v0, La0/o;->v:I

    iget-boolean v3, v0, La0/o;->c:Z

    if-eqz v3, :cond_1

    iget v4, v2, Le1/X;->J:I

    goto :goto_2

    :cond_1
    iget v4, v2, Le1/X;->I:I

    :goto_2
    sub-int/2addr v1, v4

    iget v4, v0, La0/o;->w:I

    invoke-virtual {v0, v10}, La0/o;->b(I)J

    move-result-wide v5

    iget-object v11, v0, La0/o;->l:Ljava/lang/Object;

    iget-object v12, v0, La0/o;->n:Landroidx/compose/foundation/lazy/layout/b;

    iget-object v12, v12, Landroidx/compose/foundation/lazy/layout/b;->a:LO/L;

    invoke-virtual {v12, v11}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lb0/B;

    const/4 v12, 0x0

    if-eqz v11, :cond_2

    iget-object v11, v11, Lb0/B;->a:[Lb0/y;

    aget-object v11, v11, v10

    goto :goto_3

    :cond_2
    move-object v11, v12

    :goto_3
    if-eqz v11, :cond_8

    if-eqz p2, :cond_3

    iput-wide v5, v11, Lb0/y;->r:J

    goto :goto_5

    :cond_3
    iget-wide v13, v11, Lb0/y;->r:J

    move-wide v15, v5

    sget-wide v5, Lb0/y;->s:J

    invoke-static {v13, v14, v5, v6}, LD1/j;->b(JJ)Z

    move-result v5

    if-nez v5, :cond_4

    iget-wide v5, v11, Lb0/y;->r:J

    goto :goto_4

    :cond_4
    move-wide v5, v15

    :goto_4
    iget-object v13, v11, Lb0/y;->q:Lv0/g0;

    invoke-virtual {v13}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, LD1/j;

    iget-wide v13, v13, LD1/j;->a:J

    invoke-static {v5, v6, v13, v14}, LD1/j;->d(JJ)J

    move-result-wide v13

    invoke-virtual {v0, v5, v6}, La0/o;->a(J)I

    move-result v15

    if-gt v15, v1, :cond_5

    invoke-virtual {v0, v13, v14}, La0/o;->a(J)I

    move-result v15

    if-le v15, v1, :cond_6

    :cond_5
    invoke-virtual {v0, v5, v6}, La0/o;->a(J)I

    move-result v1

    if-lt v1, v4, :cond_7

    invoke-virtual {v0, v13, v14}, La0/o;->a(J)I

    move-result v1

    if-lt v1, v4, :cond_7

    :cond_6
    iget-object v1, v11, Lb0/y;->h:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_7

    new-instance v1, Lb0/u;

    invoke-direct {v1, v11, v12}, Lb0/u;-><init>(Lb0/y;LB4/d;)V

    iget-object v4, v11, Lb0/y;->a:LU4/w;

    const/4 v5, 0x3

    invoke-static {v4, v12, v12, v1, v5}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_7
    move-wide v5, v13

    :goto_5
    iget-object v12, v11, Lb0/y;->n:LR0/c;

    goto :goto_6

    :cond_8
    move-wide v15, v5

    :goto_6
    iget-boolean v1, v0, La0/o;->g:Z

    const/16 v4, 0x20

    if-eqz v1, :cond_c

    if-eqz v3, :cond_a

    shr-long v13, v5, v4

    long-to-int v1, v13

    const-wide v13, 0xffffffffL

    and-long/2addr v5, v13

    long-to-int v5, v5

    iget v6, v0, La0/o;->u:I

    sub-int/2addr v6, v5

    if-eqz v3, :cond_9

    iget v5, v2, Le1/X;->J:I

    goto :goto_7

    :cond_9
    iget v5, v2, Le1/X;->I:I

    :goto_7
    sub-int/2addr v6, v5

    int-to-long v13, v1

    shl-long/2addr v13, v4

    int-to-long v5, v6

    const-wide v15, 0xffffffffL

    and-long/2addr v5, v15

    or-long/2addr v5, v13

    goto :goto_9

    :cond_a
    shr-long v13, v5, v4

    long-to-int v1, v13

    iget v13, v0, La0/o;->u:I

    sub-int/2addr v13, v1

    if-eqz v3, :cond_b

    iget v1, v2, Le1/X;->J:I

    goto :goto_8

    :cond_b
    iget v1, v2, Le1/X;->I:I

    :goto_8
    sub-int/2addr v13, v1

    const-wide v14, 0xffffffffL

    and-long/2addr v5, v14

    long-to-int v1, v5

    int-to-long v5, v13

    shl-long/2addr v5, v4

    move-object v13, v8

    move/from16 v17, v9

    int-to-long v8, v1

    and-long/2addr v8, v14

    or-long/2addr v5, v8

    goto :goto_a

    :cond_c
    :goto_9
    move-object v13, v8

    move/from16 v17, v9

    :goto_a
    iget-wide v8, v0, La0/o;->k:J

    invoke-static {v5, v6, v8, v9}, LD1/j;->d(JJ)J

    move-result-wide v5

    if-nez p2, :cond_d

    if-eqz v11, :cond_d

    iput-wide v5, v11, Lb0/y;->m:J

    :cond_d
    const/4 v1, 0x0

    if-eqz v3, :cond_f

    if-eqz v12, :cond_e

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v7, v2}, Le1/W;->c(Le1/W;Le1/X;)V

    iget-wide v3, v2, Le1/X;->M:J

    invoke-static {v5, v6, v3, v4}, LD1/j;->d(JJ)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4, v1, v12}, Le1/X;->I0(JFLR0/c;)V

    goto/16 :goto_d

    :cond_e
    const/4 v8, 0x6

    const/4 v9, 0x0

    move-object/from16 v1, p1

    move-wide v3, v5

    move-object v5, v9

    move v6, v8

    invoke-static/range {v1 .. v6}, Le1/W;->N(Le1/W;Le1/X;JLr4/c;I)V

    goto/16 :goto_d

    :cond_f
    sget-object v3, LD1/m;->I:LD1/m;

    if-eqz v12, :cond_12

    invoke-virtual/range {p1 .. p1}, Le1/W;->q()LD1/m;

    move-result-object v8

    if-eq v8, v3, :cond_11

    invoke-virtual/range {p1 .. p1}, Le1/W;->y()I

    move-result v3

    if-nez v3, :cond_10

    goto :goto_b

    :cond_10
    invoke-virtual/range {p1 .. p1}, Le1/W;->y()I

    move-result v3

    iget v8, v2, Le1/X;->I:I

    sub-int/2addr v3, v8

    shr-long v8, v5, v4

    long-to-int v8, v8

    sub-int/2addr v3, v8

    const-wide v8, 0xffffffffL

    and-long/2addr v5, v8

    long-to-int v5, v5

    int-to-long v14, v3

    shl-long v3, v14, v4

    int-to-long v5, v5

    and-long/2addr v5, v8

    or-long/2addr v3, v5

    invoke-static {v7, v2}, Le1/W;->c(Le1/W;Le1/X;)V

    iget-wide v5, v2, Le1/X;->M:J

    invoke-static {v3, v4, v5, v6}, LD1/j;->d(JJ)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4, v1, v12}, Le1/X;->I0(JFLR0/c;)V

    goto :goto_d

    :cond_11
    :goto_b
    invoke-static {v7, v2}, Le1/W;->c(Le1/W;Le1/X;)V

    iget-wide v3, v2, Le1/X;->M:J

    invoke-static {v5, v6, v3, v4}, LD1/j;->d(JJ)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4, v1, v12}, Le1/X;->I0(JFLR0/c;)V

    goto :goto_d

    :cond_12
    sget v8, Le1/Z;->b:I

    sget-object v8, Le1/Y;->J:Le1/Y;

    invoke-virtual/range {p1 .. p1}, Le1/W;->q()LD1/m;

    move-result-object v9

    if-eq v9, v3, :cond_14

    invoke-virtual/range {p1 .. p1}, Le1/W;->y()I

    move-result v3

    if-nez v3, :cond_13

    goto :goto_c

    :cond_13
    invoke-virtual/range {p1 .. p1}, Le1/W;->y()I

    move-result v3

    iget v9, v2, Le1/X;->I:I

    sub-int/2addr v3, v9

    shr-long v11, v5, v4

    long-to-int v9, v11

    sub-int/2addr v3, v9

    const-wide v11, 0xffffffffL

    and-long/2addr v5, v11

    long-to-int v5, v5

    int-to-long v14, v3

    shl-long v3, v14, v4

    int-to-long v5, v5

    and-long/2addr v5, v11

    or-long/2addr v3, v5

    invoke-static {v7, v2}, Le1/W;->c(Le1/W;Le1/X;)V

    iget-wide v5, v2, Le1/X;->M:J

    invoke-static {v3, v4, v5, v6}, LD1/j;->d(JJ)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4, v1, v8}, Le1/X;->H0(JFLK4/c;)V

    goto :goto_d

    :cond_14
    :goto_c
    invoke-static {v7, v2}, Le1/W;->c(Le1/W;Le1/X;)V

    iget-wide v3, v2, Le1/X;->M:J

    invoke-static {v5, v6, v3, v4}, LD1/j;->d(JJ)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4, v1, v8}, Le1/X;->H0(JFLK4/c;)V

    :goto_d
    add-int/lit8 v10, v10, 0x1

    move-object v8, v13

    move/from16 v9, v17

    goto/16 :goto_1

    :cond_15
    return-void
.end method

.method public final d(III)V
    .locals 10

    iput p1, p0, La0/o;->p:I

    iget-boolean v0, p0, La0/o;->c:Z

    if-eqz v0, :cond_0

    move v1, p3

    goto :goto_0

    :cond_0
    move v1, p2

    :goto_0
    iput v1, p0, La0/o;->u:I

    iget-object v1, p0, La0/o;->b:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_4

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Le1/X;

    mul-int/lit8 v5, v3, 0x2

    iget-object v6, p0, La0/o;->x:[I

    if-eqz v0, :cond_2

    iget-object v7, p0, La0/o;->d:LH0/f;

    if-eqz v7, :cond_1

    iget v8, v4, Le1/X;->I:I

    iget-object v9, p0, La0/o;->f:LD1/m;

    invoke-virtual {v7, v8, p2, v9}, LH0/f;->a(IILD1/m;)I

    move-result v7

    aput v7, v6, v5

    add-int/lit8 v5, v5, 0x1

    aput p1, v6, v5

    iget v4, v4, Le1/X;->J:I

    :goto_2
    add-int/2addr p1, v4

    goto :goto_3

    :cond_1
    const-string p1, "null horizontalAlignment when isVertical == true"

    invoke-static {p1}, LX/a;->b(Ljava/lang/String;)Ljava/lang/Void;

    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_2
    aput p1, v6, v5

    add-int/lit8 v5, v5, 0x1

    iget-object v7, p0, La0/o;->e:LH0/g;

    if-eqz v7, :cond_3

    iget v8, v4, Le1/X;->J:I

    invoke-virtual {v7, v8, p3}, LH0/g;->a(II)I

    move-result v7

    aput v7, v6, v5

    iget v4, v4, Le1/X;->I:I

    goto :goto_2

    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    const-string p1, "null verticalAlignment when isVertical == false"

    invoke-static {p1}, LX/a;->b(Ljava/lang/String;)Ljava/lang/Void;

    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_4
    iget p1, p0, La0/o;->h:I

    neg-int p1, p1

    iput p1, p0, La0/o;->v:I

    iget p1, p0, La0/o;->u:I

    iget p2, p0, La0/o;->i:I

    add-int/2addr p1, p2

    iput p1, p0, La0/o;->w:I

    return-void
.end method
