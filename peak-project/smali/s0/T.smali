.class public final Ls0/T;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le1/L;


# instance fields
.field public final synthetic a:Ls0/Y;


# direct methods
.method public constructor <init>(Ls0/Y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ls0/T;->a:Ls0/Y;

    return-void
.end method


# virtual methods
.method public final h(Le1/N;Ljava/util/List;J)Le1/M;
    .locals 18

    move-object/from16 v0, p2

    move-wide/from16 v1, p3

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const-string v6, "Collection contains no element matching the predicate."

    if-ge v5, v3, :cond_7

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Le1/K;

    invoke-interface {v7}, Le1/K;->U()Ljava/lang/Object;

    move-result-object v8

    instance-of v9, v8, Le1/w;

    const/4 v10, 0x0

    if-eqz v9, :cond_0

    check-cast v8, Le1/w;

    goto :goto_1

    :cond_0
    move-object v8, v10

    :goto_1
    if-eqz v8, :cond_1

    iget-object v8, v8, Le1/w;->W:Ls0/D;

    goto :goto_2

    :cond_1
    move-object v8, v10

    :goto_2
    sget-object v9, Ls0/D;->I:Ls0/D;

    if-ne v8, v9, :cond_6

    invoke-interface {v7, v1, v2}, Le1/K;->q(J)Le1/X;

    move-result-object v15

    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v3

    move v5, v4

    :goto_3
    if-ge v5, v3, :cond_5

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Le1/K;

    invoke-interface {v7}, Le1/K;->U()Ljava/lang/Object;

    move-result-object v8

    instance-of v9, v8, Le1/w;

    if-eqz v9, :cond_2

    check-cast v8, Le1/w;

    goto :goto_4

    :cond_2
    move-object v8, v10

    :goto_4
    if-eqz v8, :cond_3

    iget-object v8, v8, Le1/w;->W:Ls0/D;

    goto :goto_5

    :cond_3
    move-object v8, v10

    :goto_5
    sget-object v9, Ls0/D;->J:Ls0/D;

    if-ne v8, v9, :cond_4

    iget v0, v15, Le1/X;->I:I

    neg-int v0, v0

    invoke-static {v0, v4, v1, v2}, LD1/b;->i(IIJ)J

    move-result-wide v13

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v12, 0xb

    invoke-static/range {v8 .. v14}, LD1/a;->a(IIIIIJ)J

    move-result-wide v0

    invoke-interface {v7, v0, v1}, Le1/K;->q(J)Le1/X;

    move-result-object v12

    iget v0, v15, Le1/X;->I:I

    iget v1, v12, Le1/X;->I:I

    add-int/2addr v0, v1

    iget v1, v12, Le1/X;->J:I

    iget v2, v15, Le1/X;->J:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v2, v12, Le1/X;->J:I

    int-to-float v2, v2

    move-object/from16 v7, p0

    iget-object v3, v7, Ls0/T;->a:Ls0/Y;

    iget-object v4, v3, Ls0/Y;->i:Lv0/c0;

    invoke-virtual {v4, v2}, Lv0/c0;->i(F)V

    iget-object v2, v3, Ls0/Y;->g:Lv0/d0;

    invoke-virtual {v2, v0}, Lv0/d0;->i(I)V

    iget v2, v15, Le1/X;->I:I

    div-int/lit8 v13, v2, 0x2

    iget v2, v12, Le1/X;->I:I

    int-to-float v2, v2

    invoke-virtual {v3}, Ls0/Y;->c()F

    move-result v3

    mul-float/2addr v3, v2

    invoke-static {v3}, LM4/a;->f(F)I

    move-result v16

    iget v2, v12, Le1/X;->J:I

    sub-int v2, v1, v2

    div-int/lit8 v14, v2, 0x2

    iget v2, v15, Le1/X;->J:I

    sub-int v2, v1, v2

    div-int/lit8 v17, v2, 0x2

    new-instance v2, Ls0/S;

    move-object v11, v2

    invoke-direct/range {v11 .. v17}, Ls0/S;-><init>(Le1/X;IILe1/X;II)V

    sget-object v3, Ly4/t;->I:Ly4/t;

    move-object/from16 v8, p1

    invoke-interface {v8, v0, v1, v3, v2}, Le1/N;->z(IILjava/util/Map;LK4/c;)Le1/M;

    move-result-object v0

    return-object v0

    :cond_4
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_3

    :cond_5
    move-object/from16 v7, p0

    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0, v6}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    :cond_7
    move-object/from16 v7, p0

    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0, v6}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
