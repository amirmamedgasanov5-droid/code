.class public abstract LO3/M3;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Lv0/r;)LT/H0;
    .locals 5

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v2, LT/H0;->i:Lo0/p;

    invoke-virtual {p0, v0}, Lv0/r;->d(I)Z

    move-result v3

    invoke-virtual {p0}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_0

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-ne v4, v3, :cond_1

    :cond_0
    new-instance v4, LT/C0;

    invoke-direct {v4, v0}, LT/C0;-><init>(I)V

    invoke-virtual {p0, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    check-cast v4, LK4/a;

    invoke-static {v1, v2, v4, p0, v0}, LE0/p;->c([Ljava/lang/Object;Lo0/p;LK4/a;Lv0/r;I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, LT/H0;

    return-object p0
.end method

.method public static b(LH0/q;LT/H0;)LH0/q;
    .locals 10

    sget-object v2, LV/v0;->I:LV/v0;

    iget-object v6, p1, LT/H0;->c:LW/i;

    const/4 v8, 0x0

    const/4 v7, 0x1

    const/4 v3, 0x1

    const/4 v9, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v4, v9

    invoke-static/range {v0 .. v8}, Landroidx/compose/foundation/a;->h(LH0/q;LV/Q0;LV/v0;ZZLV/n;LW/i;ZLT/r;)LH0/q;

    move-result-object p0

    new-instance v0, Landroidx/compose/foundation/ScrollingLayoutElement;

    invoke-direct {v0, p1, v9}, Landroidx/compose/foundation/ScrollingLayoutElement;-><init>(LT/H0;Z)V

    invoke-interface {p0, v0}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method
