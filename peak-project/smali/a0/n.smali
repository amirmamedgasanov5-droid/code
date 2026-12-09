.class public final La0/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le1/M;


# instance fields
.field public final a:La0/o;

.field public final b:I

.field public final c:Z

.field public final d:F

.field public final e:Le1/M;

.field public final f:F

.field public final g:Z

.field public final h:LU4/w;

.field public final i:LD1/c;

.field public final j:J

.field public final k:Ljava/lang/Object;

.field public final l:I

.field public final m:I

.field public final n:I

.field public final o:Z

.field public final p:LV/v0;

.field public final q:I

.field public final r:I


# direct methods
.method public constructor <init>(La0/o;IZFLe1/M;FZLU4/w;LD1/c;JLjava/util/List;IIIZLV/v0;II)V
    .locals 3

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    iput-object v1, v0, La0/n;->a:La0/o;

    move v1, p2

    iput v1, v0, La0/n;->b:I

    move v1, p3

    iput-boolean v1, v0, La0/n;->c:Z

    move v1, p4

    iput v1, v0, La0/n;->d:F

    move-object v1, p5

    iput-object v1, v0, La0/n;->e:Le1/M;

    move v1, p6

    iput v1, v0, La0/n;->f:F

    move v1, p7

    iput-boolean v1, v0, La0/n;->g:Z

    move-object v1, p8

    iput-object v1, v0, La0/n;->h:LU4/w;

    move-object v1, p9

    iput-object v1, v0, La0/n;->i:LD1/c;

    move-wide v1, p10

    iput-wide v1, v0, La0/n;->j:J

    move-object v1, p12

    iput-object v1, v0, La0/n;->k:Ljava/lang/Object;

    move/from16 v1, p13

    iput v1, v0, La0/n;->l:I

    move/from16 v1, p14

    iput v1, v0, La0/n;->m:I

    move/from16 v1, p15

    iput v1, v0, La0/n;->n:I

    move/from16 v1, p16

    iput-boolean v1, v0, La0/n;->o:Z

    move-object/from16 v1, p17

    iput-object v1, v0, La0/n;->p:LV/v0;

    move/from16 v1, p18

    iput v1, v0, La0/n;->q:I

    move/from16 v1, p19

    iput v1, v0, La0/n;->r:I

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget-object v0, p0, La0/n;->e:Le1/M;

    invoke-interface {v0}, Le1/M;->a()I

    move-result v0

    return v0
.end method

.method public final b()I
    .locals 1

    iget-object v0, p0, La0/n;->e:Le1/M;

    invoke-interface {v0}, Le1/M;->b()I

    move-result v0

    return v0
.end method

.method public final c()Ljava/util/Map;
    .locals 1

    iget-object v0, p0, La0/n;->e:Le1/M;

    invoke-interface {v0}, Le1/M;->c()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public final d()V
    .locals 1

    iget-object v0, p0, La0/n;->e:Le1/M;

    invoke-interface {v0}, Le1/M;->d()V

    return-void
.end method

.method public final e()LK4/c;
    .locals 1

    iget-object v0, p0, La0/n;->e:Le1/M;

    invoke-interface {v0}, Le1/M;->e()LK4/c;

    move-result-object v0

    return-object v0
.end method

.method public final f(IZ)La0/n;
    .locals 24

    move-object/from16 v0, p0

    move/from16 v1, p1

    iget-boolean v2, v0, La0/n;->g:Z

    if-nez v2, :cond_10

    iget-object v2, v0, La0/n;->k:Ljava/lang/Object;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_10

    iget-object v4, v0, La0/n;->a:La0/o;

    if-eqz v4, :cond_10

    iget v5, v0, La0/n;->b:I

    sub-int v6, v5, v1

    if-ltz v6, :cond_10

    iget v4, v4, La0/o;->r:I

    if-ge v6, v4, :cond_10

    invoke-static {v2}, Ly4/l;->q(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La0/o;

    invoke-static {v2}, Ly4/l;->x(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La0/o;

    iget-boolean v7, v4, La0/o;->t:Z

    if-nez v7, :cond_0

    iget-boolean v7, v5, La0/o;->t:Z

    if-eqz v7, :cond_1

    :cond_0
    const/4 v1, 0x0

    goto/16 :goto_c

    :cond_1
    iget v7, v0, La0/n;->m:I

    iget v8, v0, La0/n;->l:I

    if-gez v1, :cond_2

    iget v9, v4, La0/o;->p:I

    iget v4, v4, La0/o;->r:I

    add-int/2addr v9, v4

    sub-int/2addr v9, v8

    iget v4, v5, La0/o;->p:I

    iget v5, v5, La0/o;->r:I

    add-int/2addr v4, v5

    sub-int/2addr v4, v7

    invoke-static {v9, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    neg-int v5, v1

    if-le v4, v5, :cond_f

    goto :goto_0

    :cond_2
    iget v4, v4, La0/o;->p:I

    sub-int/2addr v8, v4

    iget v4, v5, La0/o;->p:I

    sub-int/2addr v7, v4

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-le v4, v1, :cond_f

    :goto_0
    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v4

    const/4 v5, 0x0

    move v7, v5

    :goto_1
    if-ge v7, v4, :cond_c

    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, La0/o;

    iget-boolean v9, v8, La0/o;->t:Z

    if-eqz v9, :cond_4

    :cond_3
    move/from16 v19, v4

    goto/16 :goto_8

    :cond_4
    iget v9, v8, La0/o;->p:I

    add-int/2addr v9, v1

    iput v9, v8, La0/o;->p:I

    iget-object v9, v8, La0/o;->x:[I

    array-length v10, v9

    move v11, v5

    :goto_2
    iget-boolean v12, v8, La0/o;->c:Z

    if-ge v11, v10, :cond_8

    and-int/lit8 v13, v11, 0x1

    if-eqz v12, :cond_5

    if-nez v13, :cond_6

    :cond_5
    if-nez v12, :cond_7

    if-nez v13, :cond_7

    :cond_6
    aget v12, v9, v11

    add-int/2addr v12, v1

    aput v12, v9, v11

    :cond_7
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    :cond_8
    if-eqz p2, :cond_3

    iget-object v9, v8, La0/o;->b:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    move v10, v5

    :goto_3
    if-ge v10, v9, :cond_3

    iget-object v11, v8, La0/o;->l:Ljava/lang/Object;

    iget-object v13, v8, La0/o;->n:Landroidx/compose/foundation/lazy/layout/b;

    iget-object v13, v13, Landroidx/compose/foundation/lazy/layout/b;->a:LO/L;

    invoke-virtual {v13, v11}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lb0/B;

    if-eqz v11, :cond_9

    iget-object v11, v11, Lb0/B;->a:[Lb0/y;

    aget-object v11, v11, v10

    goto :goto_4

    :cond_9
    const/4 v11, 0x0

    :goto_4
    if-eqz v11, :cond_b

    iget-wide v13, v11, Lb0/y;->l:J

    const-wide v15, 0xffffffffL

    const/16 v17, 0x20

    if-eqz v12, :cond_a

    move/from16 v19, v4

    shr-long v3, v13, v17

    long-to-int v3, v3

    and-long/2addr v13, v15

    long-to-int v4, v13

    add-int/2addr v4, v1

    :goto_5
    int-to-long v13, v3

    shl-long v13, v13, v17

    int-to-long v3, v4

    and-long/2addr v3, v15

    or-long/2addr v3, v13

    goto :goto_6

    :cond_a
    move/from16 v19, v4

    shr-long v3, v13, v17

    long-to-int v3, v3

    add-int/2addr v3, v1

    and-long/2addr v13, v15

    long-to-int v4, v13

    goto :goto_5

    :goto_6
    iput-wide v3, v11, Lb0/y;->l:J

    goto :goto_7

    :cond_b
    move/from16 v19, v4

    :goto_7
    add-int/lit8 v10, v10, 0x1

    move/from16 v4, v19

    goto :goto_3

    :goto_8
    add-int/lit8 v7, v7, 0x1

    move/from16 v4, v19

    goto/16 :goto_1

    :cond_c
    new-instance v3, La0/n;

    iget-boolean v4, v0, La0/n;->c:Z

    if-nez v4, :cond_e

    if-lez v1, :cond_d

    goto :goto_9

    :cond_d
    move v7, v5

    goto :goto_a

    :cond_e
    :goto_9
    const/4 v4, 0x1

    move v7, v4

    :goto_a
    int-to-float v8, v1

    iget-object v13, v0, La0/n;->i:LD1/c;

    iget-object v1, v0, La0/n;->p:LV/v0;

    move-object/from16 v21, v1

    iget v1, v0, La0/n;->q:I

    move/from16 v22, v1

    iget v1, v0, La0/n;->r:I

    move/from16 v23, v1

    iget-object v5, v0, La0/n;->a:La0/o;

    iget-object v9, v0, La0/n;->e:Le1/M;

    iget v10, v0, La0/n;->f:F

    iget-boolean v11, v0, La0/n;->g:Z

    iget-object v12, v0, La0/n;->h:LU4/w;

    iget-wide v14, v0, La0/n;->j:J

    iget v1, v0, La0/n;->l:I

    move/from16 v17, v1

    iget v1, v0, La0/n;->m:I

    move/from16 v18, v1

    iget v1, v0, La0/n;->n:I

    move/from16 v19, v1

    iget-boolean v1, v0, La0/n;->o:Z

    move/from16 v20, v1

    move-object v4, v3

    move-object/from16 v16, v2

    invoke-direct/range {v4 .. v23}, La0/n;-><init>(La0/o;IZFLe1/M;FZLU4/w;LD1/c;JLjava/util/List;IIIZLV/v0;II)V

    goto :goto_b

    :cond_f
    const/4 v3, 0x0

    :goto_b
    return-object v3

    :goto_c
    return-object v1

    :cond_10
    const/4 v1, 0x0

    return-object v1
.end method

.method public final g()J
    .locals 7

    iget-object v0, p0, La0/n;->e:Le1/M;

    invoke-interface {v0}, Le1/M;->a()I

    move-result v1

    invoke-interface {v0}, Le1/M;->b()I

    move-result v0

    int-to-long v1, v1

    const/16 v3, 0x20

    shl-long/2addr v1, v3

    int-to-long v3, v0

    const-wide v5, 0xffffffffL

    and-long/2addr v3, v5

    or-long v0, v1, v3

    return-wide v0
.end method
