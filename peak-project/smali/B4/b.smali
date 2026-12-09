.class public final synthetic LB4/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, LB4/b;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 88

    const-string v0, "element"

    const-string v1, "acc"

    const/4 v2, 0x6

    const/4 v3, -0x1

    sget-object v4, LD1/m;->I:LD1/m;

    const/high16 v5, 0x40000000    # 2.0f

    const-wide v6, 0xffffffffL

    const/16 v8, 0x20

    const/4 v9, 0x0

    const/4 v10, 0x2

    sget-object v11, Lx4/n;->a:Lx4/n;

    const/4 v12, 0x1

    const/4 v13, 0x0

    move-object/from16 v14, p0

    iget v15, v14, LB4/b;->I:I

    packed-switch v15, :pswitch_data_0

    move-object/from16 v0, p1

    check-cast v0, LE0/c;

    move-object/from16 v1, p2

    check-cast v1, Ly1/b;

    iget-object v1, v1, Ly1/b;->I:Ljava/util/List;

    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v3

    :goto_0
    if-ge v13, v3, :cond_0

    invoke-interface {v1, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ly1/a;

    sget-object v5, Lr1/C;->t:Lo0/p;

    invoke-static {v4, v5, v0}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/2addr v13, v12

    goto :goto_0

    :cond_0
    return-object v2

    :pswitch_0
    move-object/from16 v0, p1

    check-cast v0, LE0/c;

    move-object/from16 v0, p2

    check-cast v0, LN0/b;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    iget-wide v1, v0, LN0/b;->a:J

    const-wide v3, 0x7fc000007fc00000L    # 2.247117487993712E307

    invoke-static {v1, v2, v3, v4}, LN0/b;->c(JJ)Z

    move-result v13

    :goto_1
    if-eqz v13, :cond_2

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_2

    :cond_2
    iget-wide v1, v0, LN0/b;->a:J

    shr-long/2addr v1, v8

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget-wide v2, v0, LN0/b;->a:J

    and-long/2addr v2, v6

    long-to-int v0, v2

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v1, v0}, [Ljava/lang/Float;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    :goto_2
    return-object v0

    :pswitch_1
    move-object/from16 v0, p1

    check-cast v0, LE0/c;

    move-object/from16 v0, p2

    check-cast v0, LD1/o;

    sget-wide v1, LD1/o;->c:J

    if-nez v0, :cond_3

    goto :goto_3

    :cond_3
    iget-wide v3, v0, LD1/o;->a:J

    invoke-static {v3, v4, v1, v2}, LD1/o;->a(JJ)Z

    move-result v13

    :goto_3
    if-eqz v13, :cond_4

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_4

    :cond_4
    iget-wide v1, v0, LD1/o;->a:J

    invoke-static {v1, v2}, LD1/o;->c(J)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget-wide v2, v0, LD1/o;->a:J

    invoke-static {v2, v3}, LD1/o;->b(J)J

    move-result-wide v2

    new-instance v0, LD1/p;

    invoke-direct {v0, v2, v3}, LD1/p;-><init>(J)V

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    :goto_4
    return-object v0

    :pswitch_2
    move-object/from16 v0, p1

    check-cast v0, LE0/c;

    move-object/from16 v1, p2

    check-cast v1, LO0/O;

    iget-wide v2, v1, LO0/O;->a:J

    new-instance v4, LO0/u;

    invoke-direct {v4, v2, v3}, LO0/u;-><init>(J)V

    sget-object v2, Lr1/C;->p:Lr1/B;

    invoke-static {v4, v2, v0}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v2

    new-instance v3, LN0/b;

    iget-wide v4, v1, LO0/O;->b:J

    invoke-direct {v3, v4, v5}, LN0/b;-><init>(J)V

    sget-object v4, Lr1/C;->r:Lr1/B;

    invoke-static {v3, v4, v0}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v0

    iget v1, v1, LO0/O;->c:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v2, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0

    :pswitch_3
    move-object/from16 v0, p1

    check-cast v0, LE0/c;

    move-object/from16 v0, p2

    check-cast v0, Lr1/M;

    iget-wide v1, v0, Lr1/M;->a:J

    shr-long/2addr v1, v8

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-wide v2, v0, Lr1/M;->a:J

    and-long/2addr v2, v6

    long-to-int v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v1, v0}, [Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0

    :pswitch_4
    move-object/from16 v0, p1

    check-cast v0, LE0/c;

    move-object/from16 v1, p2

    check-cast v1, Ljava/util/List;

    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v3

    :goto_5
    if-ge v13, v3, :cond_5

    invoke-interface {v1, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lr1/e;

    sget-object v5, Lr1/C;->b:Lo0/p;

    invoke-static {v4, v5, v0}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/2addr v13, v12

    goto :goto_5

    :cond_5
    return-object v2

    :pswitch_5
    move-object/from16 v0, p1

    check-cast v0, LE0/c;

    move-object/from16 v0, p2

    check-cast v0, LC1/a;

    iget v0, v0, LC1/a;->a:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0

    :pswitch_6
    move-object/from16 v0, p1

    check-cast v0, LE0/c;

    move-object/from16 v1, p2

    check-cast v1, Lr1/m;

    iget-object v2, v1, Lr1/m;->a:Ljava/lang/String;

    sget-object v3, Lr1/C;->i:Lo0/p;

    iget-object v1, v1, Lr1/m;->b:Lr1/K;

    invoke-static {v1, v3, v0}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v0

    filled-new-array {v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0

    :pswitch_7
    move-object/from16 v0, p1

    check-cast v0, LE0/c;

    move-object/from16 v0, p2

    check-cast v0, Lv1/y;

    iget v0, v0, Lv1/y;->I:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_8
    move-object/from16 v0, p1

    check-cast v0, LE0/c;

    move-object/from16 v1, p2

    check-cast v1, LC1/q;

    iget-wide v2, v1, LC1/q;->a:J

    new-instance v4, LD1/o;

    invoke-direct {v4, v2, v3}, LD1/o;-><init>(J)V

    sget-object v2, Lr1/C;->q:Lr1/B;

    invoke-static {v4, v2, v0}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v3

    new-instance v4, LD1/o;

    iget-wide v5, v1, LC1/q;->b:J

    invoke-direct {v4, v5, v6}, LD1/o;-><init>(J)V

    invoke-static {v4, v2, v0}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v0

    filled-new-array {v3, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0

    :pswitch_9
    move-object/from16 v0, p1

    check-cast v0, LE0/c;

    move-object/from16 v0, p2

    check-cast v0, LC1/p;

    iget v1, v0, LC1/p;->a:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget v0, v0, LC1/p;->b:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v1, v0}, [Ljava/lang/Float;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0

    :pswitch_a
    move-object/from16 v0, p1

    check-cast v0, LE0/c;

    move-object/from16 v0, p2

    check-cast v0, LC1/l;

    iget v0, v0, LC1/l;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_b
    move-object/from16 v0, p1

    check-cast v0, LE0/c;

    move-object/from16 v1, p2

    check-cast v1, Lr1/g;

    iget-object v2, v1, Lr1/g;->J:Ljava/lang/String;

    sget-object v3, Lr1/C;->a:Lo0/p;

    iget-object v1, v1, Lr1/g;->I:Ljava/util/List;

    invoke-static {v1, v3, v0}, Lr1/C;->a(Ljava/lang/Object;LE0/o;LE0/c;)Ljava/lang/Object;

    move-result-object v0

    filled-new-array {v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0

    :pswitch_c
    move-object/from16 v0, p1

    check-cast v0, LE0/c;

    move-object/from16 v0, p2

    check-cast v0, Lf0/s0;

    iget-object v1, v0, Lf0/s0;->a:Lv0/c0;

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget-object v0, v0, Lf0/s0;->f:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LV/v0;

    sget-object v2, LV/v0;->I:LV/v0;

    if-ne v0, v2, :cond_6

    goto :goto_6

    :cond_6
    move v12, v13

    :goto_6
    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :pswitch_d
    move-object/from16 v0, p1

    check-cast v0, LE0/c;

    move-object/from16 v0, p2

    check-cast v0, Lb0/W;

    invoke-virtual {v0}, Lb0/W;->g()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    goto :goto_7

    :cond_7
    move-object v9, v0

    :goto_7
    return-object v9

    :pswitch_e
    move-object/from16 v0, p1

    check-cast v0, LE0/c;

    move-object/from16 v0, p2

    check-cast v0, La0/s;

    iget-object v1, v0, La0/s;->e:LR0/a;

    iget-object v1, v1, LR0/a;->b:Ljava/lang/Object;

    check-cast v1, Lv0/d0;

    invoke-virtual {v1}, Lv0/d0;->h()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v0, v0, La0/s;->e:LR0/a;

    iget-object v0, v0, LR0/a;->c:Ljava/lang/Object;

    check-cast v0, Lv0/d0;

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v1, v0}, [Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :pswitch_f
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move-object/from16 v1, p2

    check-cast v1, LD1/m;

    sub-int/2addr v0, v13

    int-to-float v0, v0

    div-float/2addr v0, v5

    const/high16 v2, 0x3f800000    # 1.0f

    if-ne v1, v4, :cond_8

    goto :goto_8

    :cond_8
    int-to-float v1, v3

    mul-float/2addr v2, v1

    :goto_8
    int-to-float v1, v12

    add-float/2addr v1, v2

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_10
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move-object/from16 v1, p2

    check-cast v1, LD1/m;

    int-to-float v0, v0

    div-float/2addr v0, v5

    const/high16 v2, -0x40800000    # -1.0f

    if-ne v1, v4, :cond_9

    goto :goto_9

    :cond_9
    int-to-float v1, v3

    mul-float/2addr v2, v1

    :goto_9
    int-to-float v1, v12

    add-float/2addr v1, v2

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_11
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-object/from16 v0, p2

    check-cast v0, LY2/h;

    const-string v1, "s"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v0, v0, LY2/h;->a:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    :pswitch_12
    move-object/from16 v0, p1

    check-cast v0, La1/r;

    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    invoke-virtual {v0}, La1/r;->a()V

    return-object v11

    :pswitch_13
    move-object/from16 v0, p1

    check-cast v0, LE0/c;

    move-object/from16 v0, p2

    check-cast v0, LT/H0;

    iget-object v0, v0, LT/H0;->a:Lv0/d0;

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_14
    move-object/from16 v0, p1

    check-cast v0, Lv0/r;

    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    and-int/lit8 v2, v1, 0x3

    if-eq v2, v10, :cond_a

    move v2, v12

    goto :goto_a

    :cond_a
    move v2, v13

    :goto_a
    and-int/2addr v1, v12

    invoke-virtual {v0, v1, v2}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_b

    sget-wide v46, LO2/a;->a:J

    sget-wide v54, LO2/a;->g:J

    sget-wide v18, LO2/a;->h:J

    sget-object v1, Ls0/k;->a:Lv0/U0;

    sget-wide v20, Lu0/a;->r:J

    sget-wide v22, Lu0/a;->i:J

    sget-wide v24, Lu0/a;->d:J

    sget-wide v26, Lu0/a;->t:J

    sget-wide v28, Lu0/a;->j:J

    sget-wide v30, Lu0/a;->u:J

    sget-wide v32, Lu0/a;->k:J

    sget-wide v34, Lu0/a;->D:J

    sget-wide v36, Lu0/a;->n:J

    sget-wide v38, Lu0/a;->E:J

    sget-wide v40, Lu0/a;->o:J

    sget-wide v44, Lu0/a;->f:J

    sget-wide v48, Lu0/a;->l:J

    sget-wide v50, Lu0/a;->C:J

    sget-wide v52, Lu0/a;->m:J

    sget-wide v56, Lu0/a;->e:J

    sget-wide v58, Lu0/a;->c:J

    sget-wide v60, Lu0/a;->a:J

    sget-wide v62, Lu0/a;->g:J

    sget-wide v64, Lu0/a;->b:J

    sget-wide v66, Lu0/a;->h:J

    sget-wide v68, Lu0/a;->p:J

    sget-wide v70, Lu0/a;->q:J

    sget-wide v72, Lu0/a;->s:J

    sget-wide v74, Lu0/a;->v:J

    sget-wide v78, Lu0/a;->w:J

    sget-wide v80, Lu0/a;->x:J

    sget-wide v82, Lu0/a;->y:J

    sget-wide v84, Lu0/a;->z:J

    sget-wide v86, Lu0/a;->A:J

    sget-wide v76, Lu0/a;->B:J

    new-instance v1, Ls0/i;

    move-object v15, v1

    move-wide/from16 v16, v54

    move-wide/from16 v42, v46

    invoke-direct/range {v15 .. v87}, Ls0/i;-><init>(JJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJ)V

    invoke-static {v1, v9, v9, v0, v13}, Ls0/s;->a(Ls0/i;Ls0/A;Ls0/k0;Lv0/r;I)V

    goto :goto_b

    :cond_b
    invoke-virtual {v0}, Lv0/r;->U()V

    :goto_b
    return-object v11

    :pswitch_15
    move-object/from16 v0, p1

    check-cast v0, Lv0/r;

    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    and-int/lit8 v2, v1, 0x3

    if-eq v2, v10, :cond_c

    move v2, v12

    goto :goto_c

    :cond_c
    move v2, v13

    :goto_c
    and-int/2addr v1, v12

    invoke-virtual {v0, v1, v2}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, LH2/a;->a:LD0/g;

    invoke-virtual {v2, v0, v1}, LD0/g;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d

    :cond_d
    invoke-virtual {v0}, Lv0/r;->U()V

    :goto_d
    return-object v11

    :pswitch_16
    move-object/from16 v0, p1

    check-cast v0, Lv0/r;

    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    and-int/lit8 v3, v1, 0x3

    if-eq v3, v10, :cond_e

    move v13, v12

    :cond_e
    and-int/2addr v1, v12

    invoke-virtual {v0, v1, v13}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-static {v2, v0}, LO3/l3;->a(ILv0/r;)V

    goto :goto_e

    :cond_f
    invoke-virtual {v0}, Lv0/r;->U()V

    :goto_e
    return-object v11

    :pswitch_17
    move-object/from16 v0, p1

    check-cast v0, Lv0/r;

    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    and-int/lit8 v3, v1, 0x3

    if-eq v3, v10, :cond_10

    move v13, v12

    :cond_10
    and-int/2addr v1, v12

    invoke-virtual {v0, v1, v13}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-static {v2, v0}, LO3/S2;->a(ILv0/r;)V

    goto :goto_f

    :cond_11
    invoke-virtual {v0}, Lv0/r;->U()V

    :goto_f
    return-object v11

    :pswitch_18
    move-object/from16 v0, p1

    check-cast v0, Lv0/r;

    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    and-int/lit8 v2, v1, 0x3

    if-eq v2, v10, :cond_12

    move v2, v12

    goto :goto_10

    :cond_12
    move v2, v13

    :goto_10
    and-int/2addr v1, v12

    invoke-virtual {v0, v1, v2}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_16

    sget-object v1, LH0/n;->a:LH0/n;

    sget-object v2, LH0/c;->I:LH0/h;

    invoke-static {v2, v13}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v2

    iget-wide v3, v0, Lv0/r;->T:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual {v0}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v1, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    sget-object v5, Lg1/k;->f:Lg1/j;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lg1/j;->b:Lg1/i;

    invoke-virtual {v0}, Lv0/r;->d0()V

    iget-boolean v6, v0, Lv0/r;->S:Z

    if-eqz v6, :cond_13

    invoke-virtual {v0, v5}, Lv0/r;->k(LK4/a;)V

    goto :goto_11

    :cond_13
    invoke-virtual {v0}, Lv0/r;->n0()V

    :goto_11
    sget-object v5, Lg1/j;->f:Lg1/h;

    invoke-static {v5, v2, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->e:Lg1/h;

    invoke-static {v2, v4, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->g:Lg1/h;

    iget-boolean v4, v0, Lv0/r;->S:Z

    if-nez v4, :cond_14

    invoke-virtual {v0}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_15

    :cond_14
    invoke-static {v3, v0, v3, v2}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_15
    sget-object v2, Lg1/j;->d:Lg1/h;

    invoke-static {v2, v1, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v13, v0}, LZ2/a;->a(ILv0/r;)V

    invoke-static {v13, v0}, LI2/n;->b(ILv0/r;)V

    invoke-static {v13, v0}, LN2/c;->b(ILv0/r;)V

    invoke-virtual {v0, v12}, Lv0/r;->p(Z)V

    goto :goto_12

    :cond_16
    invoke-virtual {v0}, Lv0/r;->U()V

    :goto_12
    return-object v11

    :pswitch_19
    move-object/from16 v0, p1

    check-cast v0, LE0/c;

    return-object p2

    :pswitch_1a
    move-object/from16 v0, p1

    check-cast v0, LE0/c;

    move-object/from16 v0, p2

    check-cast v0, LE0/i;

    iget-object v1, v0, LE0/i;->J:LO/L;

    iget-object v2, v1, LO/L;->b:[Ljava/lang/Object;

    iget-object v3, v1, LO/L;->c:[Ljava/lang/Object;

    iget-object v1, v1, LO/L;->a:[J

    array-length v4, v1

    sub-int/2addr v4, v10

    iget-object v0, v0, LE0/i;->I:Ljava/util/Map;

    if-ltz v4, :cond_1b

    move v5, v13

    :goto_13
    aget-wide v6, v1, v5

    not-long v10, v6

    const/4 v8, 0x7

    shl-long/2addr v10, v8

    and-long/2addr v10, v6

    const-wide v15, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v10, v15

    cmp-long v8, v10, v15

    if-eqz v8, :cond_1a

    sub-int v8, v5, v4

    not-int v8, v8

    ushr-int/lit8 v8, v8, 0x1f

    const/16 v10, 0x8

    rsub-int/lit8 v8, v8, 0x8

    move v11, v13

    :goto_14
    if-ge v11, v8, :cond_19

    const-wide/16 v15, 0xff

    and-long/2addr v15, v6

    const-wide/16 v17, 0x80

    cmp-long v15, v15, v17

    if-gez v15, :cond_18

    shl-int/lit8 v15, v5, 0x3

    add-int/2addr v15, v11

    aget-object v9, v2, v15

    aget-object v15, v3, v15

    check-cast v15, LE0/k;

    invoke-interface {v15}, LE0/k;->g()Ljava/util/Map;

    move-result-object v15

    invoke-interface {v15}, Ljava/util/Map;->isEmpty()Z

    move-result v17

    if-eqz v17, :cond_17

    invoke-interface {v0, v9}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_15

    :cond_17
    invoke-interface {v0, v9, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_18
    :goto_15
    shr-long/2addr v6, v10

    add-int/2addr v11, v12

    const/4 v9, 0x0

    goto :goto_14

    :cond_19
    if-ne v8, v10, :cond_1b

    :cond_1a
    if-eq v5, v4, :cond_1b

    add-int/2addr v5, v12

    const/4 v9, 0x0

    goto :goto_13

    :cond_1b
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1c

    const/4 v9, 0x0

    goto :goto_16

    :cond_1c
    move-object v9, v0

    :goto_16
    return-object v9

    :pswitch_1b
    move-object/from16 v2, p1

    check-cast v2, LB4/i;

    move-object/from16 v3, p2

    check-cast v3, LB4/g;

    invoke-static {v2, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v3}, LB4/g;->getKey()LB4/h;

    move-result-object v0

    invoke-interface {v2, v0}, LB4/i;->l(LB4/h;)LB4/i;

    move-result-object v0

    sget-object v1, LB4/j;->I:LB4/j;

    if-ne v0, v1, :cond_1d

    goto :goto_18

    :cond_1d
    sget-object v2, LB4/e;->I:LB4/e;

    invoke-interface {v0, v2}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v4

    check-cast v4, LB4/f;

    if-nez v4, :cond_1e

    new-instance v1, LB4/c;

    invoke-direct {v1, v3, v0}, LB4/c;-><init>(LB4/g;LB4/i;)V

    :goto_17
    move-object v3, v1

    goto :goto_18

    :cond_1e
    invoke-interface {v0, v2}, LB4/i;->l(LB4/h;)LB4/i;

    move-result-object v0

    if-ne v0, v1, :cond_1f

    new-instance v0, LB4/c;

    invoke-direct {v0, v4, v3}, LB4/c;-><init>(LB4/g;LB4/i;)V

    move-object v3, v0

    goto :goto_18

    :cond_1f
    new-instance v1, LB4/c;

    new-instance v2, LB4/c;

    invoke-direct {v2, v3, v0}, LB4/c;-><init>(LB4/g;LB4/i;)V

    invoke-direct {v1, v4, v2}, LB4/c;-><init>(LB4/g;LB4/i;)V

    goto :goto_17

    :goto_18
    return-object v3

    :pswitch_1c
    move-object/from16 v2, p1

    check-cast v2, Ljava/lang/String;

    move-object/from16 v3, p2

    check-cast v3, LB4/g;

    invoke-static {v2, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_20

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_19

    :cond_20
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_19
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
