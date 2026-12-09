.class public abstract LR/g;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LR/i0;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x7

    invoke-static {v1, v1, v0, v2}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v0

    sput-object v0, LR/g;->a:LR/i0;

    sget-object v0, LR/N0;->a:Ljava/lang/Object;

    new-instance v0, LD1/f;

    const v2, 0x3dcccccd    # 0.1f

    invoke-direct {v0, v2}, LD1/f;-><init>(F)V

    const/4 v2, 0x3

    invoke-static {v1, v1, v0, v2}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    return-void
.end method

.method public static final a(FLR/z;Ljava/lang/String;Lv0/r;)Lv0/T0;
    .locals 9

    new-instance v0, LD1/f;

    invoke-direct {v0, p0}, LD1/f;-><init>(F)V

    sget-object v1, LR/d;->l:LR/E0;

    const/16 v8, 0x8

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/16 v7, 0x6180

    move-object v2, p1

    move-object v4, p2

    move-object v6, p3

    invoke-static/range {v0 .. v8}, LR/g;->c(Ljava/lang/Object;LR/E0;LR/l;Ljava/lang/Float;Ljava/lang/String;LK4/c;Lv0/r;II)Lv0/T0;

    move-result-object p0

    return-object p0
.end method

.method public static final b(FLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;
    .locals 11

    sget-object p4, LR/g;->a:LR/i0;

    const v0, 0x3c23d70a    # 0.01f

    const/4 v1, 0x0

    if-ne p1, p4, :cond_2

    const p1, 0x4431b71f

    invoke-virtual {p3, p1}, Lv0/r;->Z(I)V

    invoke-virtual {p3, v0}, Lv0/r;->c(F)Z

    move-result p1

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p4

    if-nez p1, :cond_0

    sget-object p1, Lv0/n;->a:Lv0/U;

    if-ne p4, p1, :cond_1

    :cond_0
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    const/4 p4, 0x0

    const/4 v2, 0x3

    invoke-static {p4, p4, p1, v2}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object p4

    invoke-virtual {p3, p4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    move-object p1, p4

    check-cast p1, LR/i0;

    invoke-virtual {p3, v1}, Lv0/r;->p(Z)V

    :goto_0
    move-object v4, p1

    goto :goto_1

    :cond_2
    const p4, 0x44336485

    invoke-virtual {p3, p4}, Lv0/r;->Z(I)V

    invoke-virtual {p3, v1}, Lv0/r;->p(Z)V

    goto :goto_0

    :goto_1
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    sget-object v3, LR/d;->j:LR/E0;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    const/16 v9, 0x6000

    const/4 v10, 0x0

    const/4 v7, 0x0

    move-object v6, p2

    move-object v8, p3

    invoke-static/range {v2 .. v10}, LR/g;->c(Ljava/lang/Object;LR/E0;LR/l;Ljava/lang/Float;Ljava/lang/String;LK4/c;Lv0/r;II)Lv0/T0;

    move-result-object p0

    return-object p0
.end method

.method public static final c(Ljava/lang/Object;LR/E0;LR/l;Ljava/lang/Float;Ljava/lang/String;LK4/c;Lv0/r;II)Lv0/T0;
    .locals 12

    move-object v0, p0

    move-object v1, p2

    move-object/from16 v2, p6

    sget-object v3, Lv0/n;->a:Lv0/U;

    and-int/lit8 v4, p8, 0x8

    const/4 v5, 0x0

    if-eqz v4, :cond_0

    move-object v4, v5

    goto :goto_0

    :cond_0
    move-object v4, p3

    :goto_0
    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v3, :cond_1

    invoke-static {v5}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v6

    invoke-virtual {v2, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    check-cast v6, Lv0/Y;

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v3, :cond_2

    new-instance v7, LR/c;

    move-object v8, p1

    invoke-direct {v7, p0, p1, v4}, LR/c;-><init>(Ljava/lang/Object;LR/E0;Ljava/lang/Object;)V

    invoke-virtual {v2, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2
    check-cast v7, LR/c;

    invoke-static/range {p5 .. p6}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v8

    if-eqz v4, :cond_3

    instance-of v9, v1, LR/i0;

    if-eqz v9, :cond_3

    move-object v9, v1

    check-cast v9, LR/i0;

    iget-object v10, v9, LR/i0;->c:Ljava/lang/Object;

    invoke-static {v10, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_3

    new-instance v1, LR/i0;

    iget v10, v9, LR/i0;->a:F

    iget v9, v9, LR/i0;->b:F

    invoke-direct {v1, v10, v9, v4}, LR/i0;-><init>(FFLjava/lang/Object;)V

    :cond_3
    invoke-static {v1, v2}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v1

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    const/4 v9, 0x6

    if-ne v4, v3, :cond_4

    const/4 v4, -0x1

    invoke-static {v4, v9, v5}, LW4/j;->a(IILW4/a;)LW4/c;

    move-result-object v4

    invoke-virtual {v2, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    check-cast v4, LW4/g;

    invoke-virtual {v2, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    and-int/lit8 v10, p7, 0xe

    xor-int/2addr v10, v9

    const/4 v11, 0x4

    if-le v10, v11, :cond_5

    invoke-virtual {v2, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_6

    :cond_5
    and-int/lit8 v9, p7, 0x6

    if-ne v9, v11, :cond_7

    :cond_6
    const/4 v9, 0x1

    goto :goto_1

    :cond_7
    const/4 v9, 0x0

    :goto_1
    or-int/2addr v5, v9

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v5, :cond_8

    if-ne v9, v3, :cond_9

    :cond_8
    new-instance v9, LG0/c;

    const/4 v5, 0x5

    invoke-direct {v9, v4, v5, p0}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v2, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v9, LK4/a;

    invoke-static {v9, v2}, Lv0/b;->g(LK4/a;Lv0/r;)V

    invoke-virtual {v2, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {v2, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v0, v5

    invoke-virtual {v2, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v0, v5

    invoke-virtual {v2, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v0, v5

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v0, :cond_a

    if-ne v5, v3, :cond_b

    :cond_a
    new-instance v5, LR/f;

    const/4 v0, 0x0

    move-object p0, v5

    move-object p1, v4

    move-object p2, v7

    move-object p3, v1

    move-object/from16 p4, v8

    move-object/from16 p5, v0

    invoke-direct/range {p0 .. p5}, LR/f;-><init>(LW4/g;LR/c;Lv0/Y;Lv0/Y;LB4/d;)V

    invoke-virtual {v2, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v5, LK4/e;

    invoke-static {v5, v4, v2}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-interface {v6}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv0/T0;

    if-nez v0, :cond_c

    iget-object v0, v7, LR/c;->c:LR/m;

    :cond_c
    return-object v0
.end method
