.class public final Lf0/H;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:I

.field public final synthetic K:Lr1/N;


# direct methods
.method public constructor <init>(IILr1/N;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lf0/H;->I:I

    iput p2, p0, Lf0/H;->J:I

    iput-object p3, p0, Lf0/H;->K:Lr1/N;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, LH0/q;

    move-object/from16 v1, p2

    check-cast v1, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    const v2, 0x1855405a

    invoke-virtual {v1, v2}, Lv0/r;->Z(I)V

    iget v2, v0, Lf0/H;->I:I

    iget v3, v0, Lf0/H;->J:I

    invoke-static {v2, v3}, Lf0/O;->u(II)V

    sget-object v4, LH0/n;->a:LH0/n;

    const v5, 0x7fffffff

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-ne v2, v7, :cond_0

    if-ne v3, v5, :cond_0

    invoke-virtual {v1, v6}, Lv0/r;->p(Z)V

    goto/16 :goto_6

    :cond_0
    sget-object v8, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v1, v8}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, LD1/c;

    sget-object v9, Lh1/n0;->k:Lv0/U0;

    invoke-virtual {v1, v9}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lv1/m;

    sget-object v10, Lh1/n0;->n:Lv0/U0;

    invoke-virtual {v1, v10}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, LD1/m;

    iget-object v11, v0, Lf0/H;->K:Lr1/N;

    invoke-virtual {v1, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v12

    invoke-virtual {v10}, Ljava/lang/Enum;->ordinal()I

    move-result v13

    invoke-virtual {v1, v13}, Lv0/r;->d(I)Z

    move-result v13

    or-int/2addr v12, v13

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    sget-object v14, Lv0/n;->a:Lv0/U;

    if-nez v12, :cond_1

    if-ne v13, v14, :cond_2

    :cond_1
    invoke-static {v11, v10}, Lr1/D;->k(Lr1/N;LD1/m;)Lr1/N;

    move-result-object v13

    invoke-virtual {v1, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2
    check-cast v13, Lr1/N;

    invoke-virtual {v1, v9}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v12

    invoke-virtual {v1, v13}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v15

    or-int/2addr v12, v15

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    if-nez v12, :cond_3

    if-ne v15, v14, :cond_7

    :cond_3
    iget-object v12, v13, Lr1/N;->a:Lr1/E;

    iget-object v15, v12, Lr1/E;->f:Lv1/n;

    iget-object v6, v12, Lr1/E;->c:Lv1/y;

    if-nez v6, :cond_4

    sget-object v6, Lv1/y;->M:Lv1/y;

    :cond_4
    iget-object v5, v12, Lr1/E;->d:Lv1/u;

    if-eqz v5, :cond_5

    iget v5, v5, Lv1/u;->a:I

    goto :goto_0

    :cond_5
    const/4 v5, 0x0

    :goto_0
    iget-object v12, v12, Lr1/E;->e:Lv1/v;

    if-eqz v12, :cond_6

    iget v12, v12, Lv1/v;->a:I

    goto :goto_1

    :cond_6
    const v12, 0xffff

    :goto_1
    move-object v7, v9

    check-cast v7, Lv1/o;

    invoke-virtual {v7, v15, v6, v5, v12}, Lv1/o;->b(Lv1/n;Lv1/y;II)Lv1/L;

    move-result-object v15

    invoke-virtual {v1, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v15, Lv0/T0;

    invoke-interface {v15}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    invoke-virtual {v1, v9}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v6, v7

    invoke-virtual {v1, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v6, v7

    invoke-virtual {v10}, Ljava/lang/Enum;->ordinal()I

    move-result v7

    invoke-virtual {v1, v7}, Lv0/r;->d(I)Z

    move-result v7

    or-int/2addr v6, v7

    invoke-virtual {v1, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v5, v6

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    const-wide v16, 0xffffffffL

    if-nez v5, :cond_8

    if-ne v6, v14, :cond_9

    :cond_8
    sget-object v5, Lf0/h0;->a:Ljava/lang/String;

    const/4 v6, 0x1

    invoke-static {v13, v8, v9, v5, v6}, Lf0/h0;->a(Lr1/N;LD1/c;Lv1/m;Ljava/lang/String;I)J

    move-result-wide v18

    and-long v5, v18, v16

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v1, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v5

    invoke-interface {v15}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v1, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    invoke-virtual {v1, v9}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v12

    or-int/2addr v7, v12

    invoke-virtual {v1, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v11

    or-int/2addr v7, v11

    invoke-virtual {v10}, Ljava/lang/Enum;->ordinal()I

    move-result v10

    invoke-virtual {v1, v10}, Lv0/r;->d(I)Z

    move-result v10

    or-int/2addr v7, v10

    invoke-virtual {v1, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v6, v7

    invoke-virtual {v1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-nez v6, :cond_a

    if-ne v7, v14, :cond_b

    :cond_a
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lf0/h0;->a:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v10, 0xa

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x2

    invoke-static {v13, v8, v9, v6, v7}, Lf0/h0;->a(Lr1/N;LD1/c;Lv1/m;Ljava/lang/String;I)J

    move-result-wide v6

    and-long v6, v6, v16

    long-to-int v6, v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v1, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v6

    sub-int/2addr v6, v5

    const/4 v7, 0x0

    const/4 v9, 0x1

    if-ne v2, v9, :cond_c

    move-object v2, v7

    :goto_2
    const v10, 0x7fffffff

    goto :goto_3

    :cond_c
    sub-int/2addr v2, v9

    mul-int/2addr v2, v6

    add-int/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_2

    :goto_3
    if-ne v3, v10, :cond_d

    goto :goto_4

    :cond_d
    sub-int/2addr v3, v9

    mul-int/2addr v3, v6

    add-int/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    :goto_4
    const/high16 v3, 0x7fc00000    # Float.NaN

    if-eqz v2, :cond_e

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {v8, v2}, LD1/c;->L0(I)F

    move-result v2

    goto :goto_5

    :cond_e
    move v2, v3

    :goto_5
    if-eqz v7, :cond_f

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-interface {v8, v3}, LD1/c;->L0(I)F

    move-result v3

    :cond_f
    invoke-static {v4, v2, v3}, Landroidx/compose/foundation/layout/c;->f(LH0/q;FF)LH0/q;

    move-result-object v4

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    :goto_6
    return-object v4
.end method
