.class public final LY/L;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY/e0;


# instance fields
.field public final a:LY/f;

.field public final b:LY/h;

.field public final c:F

.field public final d:LY/w;

.field public final e:F

.field public final f:I

.field public final g:I

.field public final h:LY/J;


# direct methods
.method public constructor <init>(LY/f;LY/h;FLY/w;FIILY/J;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LY/L;->a:LY/f;

    iput-object p2, p0, LY/L;->b:LY/h;

    iput p3, p0, LY/L;->c:F

    iput-object p4, p0, LY/L;->d:LY/w;

    iput p5, p0, LY/L;->e:F

    iput p6, p0, LY/L;->f:I

    iput p7, p0, LY/L;->g:I

    iput-object p8, p0, LY/L;->h:LY/J;

    return-void
.end method

.method public static a(Ljava/util/List;IIIIILY/J;)I
    .locals 27

    move-object/from16 v0, p0

    move/from16 v1, p1

    invoke-interface/range {p0 .. p0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v10, 0x0

    invoke-static {v10, v10}, LO/k;->a(II)J

    move-result-wide v11

    if-eqz v2, :cond_0

    goto/16 :goto_c

    :cond_0
    const v13, 0x7fffffff

    invoke-static {v10, v1, v10, v13}, LD1/b;->a(IIII)J

    move-result-wide v5

    new-instance v25, LY/C;

    move-object/from16 v2, v25

    move/from16 v3, p4

    move-object/from16 v4, p6

    move/from16 v7, p5

    move/from16 v8, p2

    move/from16 v9, p3

    invoke-direct/range {v2 .. v9}, LY/C;-><init>(ILY/J;JIII)V

    invoke-static {v10, v0}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Le1/K;

    if-eqz v2, :cond_1

    invoke-interface {v2, v1}, Le1/K;->z0(I)I

    move-result v3

    goto :goto_0

    :cond_1
    move v3, v10

    :goto_0
    if-eqz v2, :cond_2

    invoke-interface {v2, v3}, Le1/K;->m0(I)I

    move-result v4

    goto :goto_1

    :cond_2
    move v4, v10

    :goto_1
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x1

    if-le v5, v6, :cond_3

    move v15, v6

    goto :goto_2

    :cond_3
    move v15, v10

    :goto_2
    invoke-static {v1, v13}, LO/k;->a(II)J

    move-result-wide v17

    if-nez v2, :cond_4

    const/16 v19, 0x0

    goto :goto_3

    :cond_4
    invoke-static {v4, v3}, LO/k;->a(II)J

    move-result-wide v7

    new-instance v2, LO/k;

    invoke-direct {v2, v7, v8}, LO/k;-><init>(J)V

    move-object/from16 v19, v2

    :goto_3
    const/16 v16, 0x0

    const/4 v2, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v14, v25

    move/from16 v20, v2

    move/from16 v21, v7

    move/from16 v22, v8

    invoke-virtual/range {v14 .. v24}, LY/C;->b(ZIJLO/k;IIIZZ)LY/B;

    move-result-object v9

    iget-boolean v9, v9, LY/B;->b:Z

    if-eqz v9, :cond_5

    invoke-virtual/range {p6 .. p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto/16 :goto_c

    :cond_5
    invoke-interface/range {p0 .. p0}, Ljava/util/Collection;->size()I

    move-result v9

    move v12, v1

    move v11, v10

    move v14, v11

    move/from16 v26, v14

    :goto_4
    if-ge v11, v9, :cond_d

    sub-int v4, v12, v4

    add-int/lit8 v12, v11, 0x1

    invoke-static {v8, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v12, v0}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Le1/K;

    if-eqz v8, :cond_6

    invoke-interface {v8, v1}, Le1/K;->z0(I)I

    move-result v14

    move v15, v14

    goto :goto_5

    :cond_6
    move v15, v10

    :goto_5
    if-eqz v8, :cond_7

    invoke-interface {v8, v15}, Le1/K;->m0(I)I

    move-result v14

    add-int v14, v14, p2

    goto :goto_6

    :cond_7
    move v14, v10

    :goto_6
    add-int/lit8 v11, v11, 0x2

    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v11, v5, :cond_8

    move v5, v6

    goto :goto_7

    :cond_8
    move v5, v10

    :goto_7
    sub-int v11, v12, v26

    invoke-static {v4, v13}, LO/k;->a(II)J

    move-result-wide v17

    if-nez v8, :cond_9

    move/from16 p6, v7

    const/16 v19, 0x0

    goto :goto_8

    :cond_9
    move/from16 p6, v7

    invoke-static {v14, v15}, LO/k;->a(II)J

    move-result-wide v6

    new-instance v10, LO/k;

    invoke-direct {v10, v6, v7}, LO/k;-><init>(J)V

    move-object/from16 v19, v10

    :goto_8
    const/16 v23, 0x0

    const/16 v24, 0x0

    move v10, v14

    move-object/from16 v14, v25

    move v6, v15

    move v15, v5

    move/from16 v16, v11

    move/from16 v20, v2

    move/from16 v21, p6

    move/from16 v22, v3

    invoke-virtual/range {v14 .. v24}, LY/C;->b(ZIJLO/k;IIIZZ)LY/B;

    move-result-object v5

    iget-boolean v7, v5, LY/B;->a:Z

    if-eqz v7, :cond_c

    add-int v3, v3, p3

    add-int v7, v3, p6

    if-eqz v8, :cond_a

    const/16 v16, 0x1

    goto :goto_9

    :cond_a
    const/16 v16, 0x0

    :goto_9
    move-object/from16 v14, v25

    move-object v15, v5

    move/from16 v17, v2

    move/from16 v18, v7

    move/from16 v19, v4

    move/from16 v20, v11

    invoke-virtual/range {v14 .. v20}, LY/C;->a(LY/B;ZIIII)LY/c;

    sub-int v14, v10, p2

    add-int/lit8 v2, v2, 0x1

    iget-boolean v3, v5, LY/B;->b:Z

    if-eqz v3, :cond_b

    move v14, v12

    goto :goto_b

    :cond_b
    move v3, v1

    move/from16 v26, v12

    move v4, v14

    const/4 v8, 0x0

    goto :goto_a

    :cond_c
    move/from16 v7, p6

    move v8, v3

    move v3, v4

    move v4, v10

    :goto_a
    move v11, v12

    move v14, v11

    const/4 v10, 0x0

    move v12, v3

    move v3, v6

    const/4 v6, 0x1

    goto/16 :goto_4

    :cond_d
    move/from16 p6, v7

    :goto_b
    sub-int v7, v7, p3

    invoke-static {v7, v14}, LO/k;->a(II)J

    move-result-wide v11

    :goto_c
    const/16 v0, 0x20

    shr-long v0, v11, v0

    long-to-int v0, v0

    return v0
.end method


# virtual methods
.method public final b(ILe1/N;[I[I)V
    .locals 6

    invoke-interface {p2}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v4

    iget-object v0, p0, LY/L;->a:LY/f;

    move-object v1, p2

    move v2, p1

    move-object v3, p3

    move-object v5, p4

    invoke-interface/range {v0 .. v5}, LY/f;->b(Le1/N;I[ILD1/m;[I)V

    return-void
.end method

.method public final d(Le1/X;)I
    .locals 0

    invoke-virtual {p1}, Le1/X;->C0()I

    move-result p1

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, LY/L;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, LY/L;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, LY/L;->a:LY/f;

    iget-object v3, p1, LY/L;->a:LY/f;

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, LY/L;->b:LY/h;

    iget-object v3, p1, LY/L;->b:LY/h;

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget v1, p0, LY/L;->c:F

    iget v3, p1, LY/L;->c:F

    invoke-static {v1, v3}, LD1/f;->a(FF)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, LY/L;->d:LY/w;

    iget-object v3, p1, LY/L;->d:LY/w;

    invoke-virtual {v1, v3}, LY/w;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget v1, p0, LY/L;->e:F

    iget v3, p1, LY/L;->e:F

    invoke-static {v1, v3}, LD1/f;->a(FF)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget v1, p0, LY/L;->f:I

    iget v3, p1, LY/L;->f:I

    if-eq v1, v3, :cond_7

    return v2

    :cond_7
    iget v1, p0, LY/L;->g:I

    iget v3, p1, LY/L;->g:I

    if-eq v1, v3, :cond_8

    return v2

    :cond_8
    iget-object v1, p0, LY/L;->h:LY/J;

    iget-object p1, p1, LY/L;->h:LY/J;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    return v2

    :cond_9
    return v0
.end method

.method public final f(Le1/X;)I
    .locals 0

    invoke-virtual {p1}, Le1/X;->F0()I

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .locals 3

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v0

    const/16 v1, 0x1f

    mul-int/2addr v0, v1

    iget-object v2, p0, LY/L;->a:LY/f;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v2, v0

    mul-int/2addr v2, v1

    iget-object v0, p0, LY/L;->b:LY/h;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    iget v2, p0, LY/L;->c:F

    invoke-static {v2, v0, v1}, LA/f;->a(FII)I

    move-result v0

    iget-object v2, p0, LY/L;->d:LY/w;

    invoke-virtual {v2}, LY/w;->hashCode()I

    move-result v2

    add-int/2addr v2, v0

    mul-int/2addr v2, v1

    iget v0, p0, LY/L;->e:F

    invoke-static {v0, v2, v1}, LA/f;->a(FII)I

    move-result v0

    iget v2, p0, LY/L;->f:I

    invoke-static {v2, v0, v1}, LA/f;->b(III)I

    move-result v0

    iget v2, p0, LY/L;->g:I

    invoke-static {v2, v0, v1}, LA/f;->b(III)I

    move-result v0

    iget-object v1, p0, LY/L;->h:LY/J;

    invoke-virtual {v1}, LY/J;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final i(IIIZ)J
    .locals 1

    sget-object v0, LY/g0;->a:LY/i0;

    const/4 v0, 0x0

    if-nez p4, :cond_0

    invoke-static {p1, p2, v0, p3}, LD1/b;->a(IIII)J

    move-result-wide p1

    goto :goto_0

    :cond_0
    invoke-static {p1, p2, v0, p3}, LO3/x;->b(IIII)J

    move-result-wide p1

    :goto_0
    return-wide p1
.end method

.method public final j([Le1/X;Le1/N;[III[IIII)Le1/M;
    .locals 11

    sget-object v8, LD1/m;->I:LD1/m;

    new-instance v10, LY/K;

    move-object v0, v10

    move-object/from16 v1, p6

    move/from16 v2, p7

    move/from16 v3, p8

    move/from16 v4, p9

    move-object v5, p1

    move-object v6, p0

    move/from16 v7, p5

    move-object v9, p3

    invoke-direct/range {v0 .. v9}, LY/K;-><init>([IIII[Le1/X;LY/L;ILD1/m;[I)V

    sget-object v0, Ly4/t;->I:Ly4/t;

    move-object v1, p2

    move v2, p4

    move/from16 v3, p5

    invoke-interface {p2, p4, v3, v0, v10}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object v0

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FlowMeasurePolicy(isHorizontal=true, horizontalArrangement="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, LY/L;->a:LY/f;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", verticalArrangement="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LY/L;->b:LY/h;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mainAxisSpacing="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, LY/L;->c:F

    invoke-static {v1}, LD1/f;->b(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", crossAxisAlignment="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LY/L;->d:LY/w;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", crossAxisArrangementSpacing="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, LY/L;->e:F

    invoke-static {v1}, LD1/f;->b(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", maxItemsInMainAxis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, LY/L;->f:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", maxLines="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, LY/L;->g:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", overflow="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LY/L;->h:LY/J;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
