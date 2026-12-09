.class public abstract LO3/w4;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(ZLK4/a;Lv0/r;II)V
    .locals 7

    const v0, -0x158b58d6

    invoke-virtual {p2, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p4, 0x1

    if-eqz v0, :cond_0

    or-int/lit8 v1, p3, 0x6

    goto :goto_1

    :cond_0
    and-int/lit8 v1, p3, 0x6

    if-nez v1, :cond_2

    invoke-virtual {p2, p0}, Lv0/r;->g(Z)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x4

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    :goto_0
    or-int/2addr v1, p3

    goto :goto_1

    :cond_2
    move v1, p3

    :goto_1
    and-int/lit8 v2, p3, 0x30

    if-nez v2, :cond_4

    invoke-virtual {p2, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x20

    goto :goto_2

    :cond_3
    const/16 v2, 0x10

    :goto_2
    or-int/2addr v1, v2

    :cond_4
    and-int/lit8 v1, v1, 0x13

    const/16 v2, 0x12

    if-ne v1, v2, :cond_6

    invoke-virtual {p2}, Lv0/r;->D()Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {p2}, Lv0/r;->U()V

    goto/16 :goto_4

    :cond_6
    :goto_3
    if-eqz v0, :cond_7

    const/4 p0, 0x1

    :cond_7
    invoke-static {p1, p2}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v0

    const v1, -0x39e2b8c9

    invoke-virtual {p2, v1}, Lv0/r;->a0(I)V

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lv0/n;->a:Lv0/U;

    if-ne v1, v2, :cond_8

    new-instance v1, Lc/e;

    invoke-direct {v1, v0, p0}, Lc/e;-><init>(Lv0/Y;Z)V

    invoke-virtual {p2, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    check-cast v1, Lc/e;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lv0/r;->p(Z)V

    const v3, -0x39e2b7b9

    invoke-virtual {p2, v3}, Lv0/r;->a0(I)V

    invoke-virtual {p2, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {p2, p0}, Lv0/r;->g(Z)Z

    move-result v4

    or-int/2addr v3, v4

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_9

    if-ne v4, v2, :cond_a

    :cond_9
    new-instance v4, Lc/c;

    invoke-direct {v4, v1, p0}, Lc/c;-><init>(Lc/e;Z)V

    invoke-virtual {p2, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    check-cast v4, LK4/a;

    invoke-virtual {p2, v0}, Lv0/r;->p(Z)V

    invoke-static {v4, p2}, Lv0/b;->g(LK4/a;Lv0/r;)V

    invoke-static {p2}, Lc/h;->a(Lv0/r;)Lb/F;

    move-result-object v3

    if-eqz v3, :cond_e

    invoke-interface {v3}, Lb/F;->c()Lb/D;

    move-result-object v3

    invoke-static {}, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->getLocalLifecycleOwner()Lv0/o0;

    move-result-object v4

    invoke-virtual {p2, v4}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/lifecycle/u;

    const v5, -0x39e2b650

    invoke-virtual {p2, v5}, Lv0/r;->a0(I)V

    invoke-virtual {p2, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {p2, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v5, v6

    invoke-virtual {p2, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v5, v6

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v5, :cond_b

    if-ne v6, v2, :cond_c

    :cond_b
    new-instance v6, LG1/i;

    const/16 v2, 0x8

    invoke-direct {v6, v3, v4, v1, v2}, LG1/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {p2, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    check-cast v6, LK4/c;

    invoke-virtual {p2, v0}, Lv0/r;->p(Z)V

    invoke-static {v4, v3, v6, p2}, Lv0/b;->d(Ljava/lang/Object;Ljava/lang/Object;LK4/c;Lv0/r;)V

    :goto_4
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_d

    new-instance v0, Lc/d;

    invoke-direct {v0, p0, p1, p3, p4}, Lc/d;-><init>(ZLK4/a;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_d
    return-void

    :cond_e
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "No OnBackPressedDispatcherOwner was provided via LocalOnBackPressedDispatcherOwner"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
