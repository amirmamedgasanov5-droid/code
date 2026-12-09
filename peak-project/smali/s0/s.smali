.class public abstract Ls0/s;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget-object v0, Ls0/j;->O:Ls0/j;

    new-instance v1, Lv0/T;

    invoke-direct {v1, v0}, Lv0/T;-><init>(LK4/a;)V

    return-void
.end method

.method public static final a(Ls0/i;Ls0/A;Ls0/k0;Lv0/r;I)V
    .locals 11

    sget-object v0, LH2/a;->b:LD0/g;

    const v1, -0x7ec9fb7e

    invoke-virtual {p3, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, p4, 0x6

    if-nez v1, :cond_1

    invoke-virtual {p3, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    :goto_0
    or-int/2addr v1, p4

    goto :goto_1

    :cond_1
    move v1, p4

    :goto_1
    and-int/lit8 v2, p4, 0x30

    if-nez v2, :cond_2

    or-int/lit8 v1, v1, 0x10

    :cond_2
    and-int/lit16 v2, p4, 0x180

    if-nez v2, :cond_3

    or-int/lit16 v1, v1, 0x80

    :cond_3
    and-int/lit16 v2, p4, 0xc00

    if-nez v2, :cond_5

    invoke-virtual {p3, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/16 v0, 0x800

    goto :goto_2

    :cond_4
    const/16 v0, 0x400

    :goto_2
    or-int/2addr v1, v0

    :cond_5
    and-int/lit16 v0, v1, 0x493

    const/16 v1, 0x492

    if-ne v0, v1, :cond_7

    invoke-virtual {p3}, Lv0/r;->D()Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_4

    :cond_6
    invoke-virtual {p3}, Lv0/r;->U()V

    :goto_3
    move-object v5, p1

    move-object v6, p2

    goto/16 :goto_7

    :cond_7
    :goto_4
    invoke-virtual {p3}, Lv0/r;->W()V

    and-int/lit8 v0, p4, 0x1

    if-eqz v0, :cond_9

    invoke-virtual {p3}, Lv0/r;->A()Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_5

    :cond_8
    invoke-virtual {p3}, Lv0/r;->U()V

    goto :goto_6

    :cond_9
    :goto_5
    sget-object p1, Ls0/B;->a:Lv0/U0;

    invoke-virtual {p3, p1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ls0/A;

    sget-object p2, Ls0/l0;->a:Lv0/U0;

    invoke-virtual {p3, p2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ls0/k0;

    :goto_6
    invoke-virtual {p3}, Lv0/r;->q()V

    const/4 v0, 0x7

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v1, p3, v2, v0}, Ls0/x;->a(FLv0/r;II)LT/b0;

    move-result-object v0

    iget-wide v1, p0, Ls0/i;->a:J

    invoke-virtual {p3, v1, v2}, Lv0/r;->e(J)Z

    move-result v3

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_a

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-ne v4, v3, :cond_b

    :cond_a
    new-instance v4, Lq0/g0;

    const v3, 0x3ecccccd    # 0.4f

    invoke-static {v1, v2, v3}, LO0/u;->b(JF)J

    move-result-wide v5

    invoke-direct {v4, v1, v2, v5, v6}, Lq0/g0;-><init>(JJ)V

    invoke-virtual {p3, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v4, Lq0/g0;

    sget-object v1, Ls0/k;->a:Lv0/U0;

    invoke-virtual {v1, p0}, Lv0/U0;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v5

    sget-object v1, Landroidx/compose/foundation/c;->a:Lv0/B;

    invoke-virtual {v1, v0}, Lv0/B;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v6

    sget-object v0, Lr0/A;->a:Lv0/U0;

    sget-object v1, Ls0/l;->a:Ls0/l;

    invoke-virtual {v0, v1}, Lv0/U0;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v7

    sget-object v0, Ls0/B;->a:Lv0/U0;

    invoke-virtual {v0, p1}, Lv0/U0;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v8

    sget-object v0, Lq0/h0;->a:Lv0/B;

    invoke-virtual {v0, v4}, Lv0/B;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v9

    sget-object v0, Ls0/l0;->a:Lv0/U0;

    invoke-virtual {v0, p2}, Lv0/U0;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v10

    filled-new-array/range {v5 .. v10}, [Lq/u0;

    move-result-object v0

    new-instance v1, LH0/m;

    const/4 v2, 0x7

    invoke-direct {v1, v2, p2}, LH0/m;-><init>(ILjava/lang/Object;)V

    const v2, -0x3f9276be

    invoke-static {v2, v1, p3}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v1

    const/16 v2, 0x38

    invoke-static {v0, v1, p3, v2}, Lv0/b;->b([Lq/u0;LD0/g;Lv0/r;I)V

    goto/16 :goto_3

    :goto_7
    invoke-virtual {p3}, Lv0/r;->t()Lv0/p0;

    move-result-object p1

    if-eqz p1, :cond_c

    new-instance p2, LG1/p;

    const/4 v8, 0x3

    move-object v3, p2

    move-object v4, p0

    move v7, p4

    invoke-direct/range {v3 .. v8}, LG1/p;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object p2, p1, Lv0/p0;->d:LK4/e;

    :cond_c
    return-void
.end method
