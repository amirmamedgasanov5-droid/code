.class public abstract LO3/v4;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Lf/a;LK4/c;Lv0/r;I)Lc/i;
    .locals 12

    const p3, -0x53f413f7

    invoke-virtual {p2, p3}, Lv0/r;->a0(I)V

    invoke-static {p0, p2}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    invoke-static {p1, p2}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v5

    const/4 p1, 0x0

    new-array v6, p1, [Ljava/lang/Object;

    sget-object v8, Lc/b;->J:Lc/b;

    const/4 v11, 0x6

    const/4 v7, 0x0

    const/16 v10, 0xc00

    move-object v9, p2

    invoke-static/range {v6 .. v11}, LE0/p;->d([Ljava/lang/Object;Lo0/p;LK4/a;Lv0/r;II)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    sget-object v0, Lc/g;->a:Lv0/B;

    const v0, 0x548547d7

    invoke-virtual {p2, v0}, Lv0/r;->a0(I)V

    sget-object v0, Lc/g;->a:Lv0/B;

    invoke-virtual {p2, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le/f;

    if-nez v0, :cond_2

    sget-object v0, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {p2, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    :goto_0
    instance-of v1, v0, Landroid/content/ContextWrapper;

    if-eqz v1, :cond_1

    instance-of v1, v0, Le/f;

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_1
    check-cast v0, Le/f;

    :cond_2
    invoke-virtual {p2, p1}, Lv0/r;->p(Z)V

    if-eqz v0, :cond_9

    invoke-interface {v0}, Le/f;->b()Lb/l;

    move-result-object v6

    const v0, -0x63b461e4

    invoke-virtual {p2, v0}, Lv0/r;->a0(I)V

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v7, Lv0/n;->a:Lv0/U;

    if-ne v0, v7, :cond_3

    new-instance v0, Lc/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p2, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    move-object v1, v0

    check-cast v1, Lc/a;

    invoke-virtual {p2, p1}, Lv0/r;->p(Z)V

    const v0, -0x63b4619a

    invoke-virtual {p2, v0}, Lv0/r;->a0(I)V

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v7, :cond_4

    new-instance v0, Lc/i;

    invoke-direct {v0, v1}, Lc/i;-><init>(Lc/a;)V

    invoke-virtual {p2, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    move-object v8, v0

    check-cast v8, Lc/i;

    invoke-virtual {p2, p1}, Lv0/r;->p(Z)V

    const v0, -0x63b4608e

    invoke-virtual {p2, v0}, Lv0/r;->a0(I)V

    invoke-virtual {p2, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {p2, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v0, v2

    invoke-virtual {p2, p3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v0, v2

    invoke-virtual {p2, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v0, v2

    invoke-virtual {p2, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v0, v2

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v0, :cond_5

    if-ne v2, v7, :cond_6

    :cond_5
    new-instance v9, LH1/k;

    move-object v0, v9

    move-object v2, v6

    move-object v3, p3

    move-object v4, p0

    invoke-direct/range {v0 .. v5}, LH1/k;-><init>(Lc/a;Lb/l;Ljava/lang/String;Lf/a;Lv0/Y;)V

    invoke-virtual {p2, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v2, v9

    :cond_6
    check-cast v2, LK4/c;

    invoke-virtual {p2, p1}, Lv0/r;->p(Z)V

    invoke-virtual {p2, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {p2, p3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result p3

    or-int/2addr p3, v0

    invoke-virtual {p2, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result p0

    or-int/2addr p0, p3

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p3

    if-nez p0, :cond_7

    if-ne p3, v7, :cond_8

    :cond_7
    new-instance p3, Lv0/F;

    invoke-direct {p3, v2}, Lv0/F;-><init>(LK4/c;)V

    invoke-virtual {p2, p3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    check-cast p3, Lv0/F;

    invoke-virtual {p2, p1}, Lv0/r;->p(Z)V

    return-object v8

    :cond_9
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "No ActivityResultRegistryOwner was provided via LocalActivityResultRegistryOwner"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
