.class public abstract Landroidx/compose/foundation/a;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(LH0/q;JLO0/P;)LH0/q;
    .locals 1

    new-instance v0, Landroidx/compose/foundation/BackgroundElement;

    invoke-direct {v0, p1, p2, p3}, Landroidx/compose/foundation/BackgroundElement;-><init>(JLO0/P;)V

    invoke-interface {p0, v0}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic b(JLH0/q;)LH0/q;
    .locals 1

    sget-object v0, LO0/q;->a:LO0/L;

    invoke-static {p2, p0, p1, v0}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static c(LH0/q;LW/i;LT/b0;ZLo1/g;LK4/a;I)LH0/q;
    .locals 8

    and-int/lit8 v0, p6, 0x4

    if-eqz v0, :cond_0

    const/4 p3, 0x1

    :cond_0
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_1

    const/4 p4, 0x0

    :cond_1
    instance-of p6, p2, LT/g0;

    const/4 v5, 0x0

    if-eqz p6, :cond_2

    move-object v2, p2

    check-cast v2, LT/g0;

    new-instance p2, Landroidx/compose/foundation/ClickableElement;

    const/4 v3, 0x0

    move-object v0, p2

    move-object v1, p1

    move v4, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Landroidx/compose/foundation/ClickableElement;-><init>(LW/i;LT/g0;ZZLjava/lang/String;Lo1/g;LK4/a;)V

    goto :goto_0

    :cond_2
    if-nez p2, :cond_3

    new-instance p2, Landroidx/compose/foundation/ClickableElement;

    const/4 v3, 0x0

    const/4 v2, 0x0

    move-object v0, p2

    move-object v1, p1

    move v4, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Landroidx/compose/foundation/ClickableElement;-><init>(LW/i;LT/g0;ZZLjava/lang/String;Lo1/g;LK4/a;)V

    goto :goto_0

    :cond_3
    sget-object p6, LH0/n;->a:LH0/n;

    if-eqz p1, :cond_4

    invoke-static {p6, p1, p2}, Landroidx/compose/foundation/c;->a(LH0/q;LW/i;LT/b0;)LH0/q;

    move-result-object p2

    new-instance p6, Landroidx/compose/foundation/ClickableElement;

    const/4 v3, 0x0

    const/4 v2, 0x0

    move-object v0, p6

    move-object v1, p1

    move v4, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Landroidx/compose/foundation/ClickableElement;-><init>(LW/i;LT/g0;ZZLjava/lang/String;Lo1/g;LK4/a;)V

    invoke-interface {p2, p6}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p2

    goto :goto_0

    :cond_4
    new-instance p1, Landroidx/compose/foundation/b;

    move-object v0, p1

    move-object v1, p2

    move v2, p3

    move-object v3, v5

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Landroidx/compose/foundation/b;-><init>(LT/b0;ZLjava/lang/String;Lo1/g;LK4/a;)V

    invoke-static {p6, p1}, LH0/a;->b(LH0/q;LK4/f;)LH0/q;

    move-result-object p2

    :goto_0
    invoke-interface {p0, p2}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static d(LH0/q;ZLjava/lang/String;LK4/a;)LH0/q;
    .locals 9

    new-instance v8, Landroidx/compose/foundation/ClickableElement;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v1, 0x0

    const/4 v6, 0x0

    move-object v0, v8

    move v4, p1

    move-object v5, p2

    move-object v7, p3

    invoke-direct/range {v0 .. v7}, Landroidx/compose/foundation/ClickableElement;-><init>(LW/i;LT/g0;ZZLjava/lang/String;Lo1/g;LK4/a;)V

    invoke-interface {p0, v8}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static final e(LH0/q;ZLW/i;)LH0/q;
    .locals 0

    if-eqz p1, :cond_0

    new-instance p1, Landroidx/compose/foundation/FocusableElement;

    invoke-direct {p1, p2}, Landroidx/compose/foundation/FocusableElement;-><init>(LW/i;)V

    goto :goto_0

    :cond_0
    sget-object p1, LH0/n;->a:LH0/n;

    :goto_0
    invoke-interface {p0, p1}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static f(LH0/q;LW/i;)LH0/q;
    .locals 1

    new-instance v0, Landroidx/compose/foundation/HoverableElement;

    invoke-direct {v0, p1}, Landroidx/compose/foundation/HoverableElement;-><init>(LW/i;)V

    invoke-interface {p0, v0}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static final g(Landroid/view/KeyEvent;)Z
    .locals 4

    invoke-static {p0}, LY0/c;->a(Landroid/view/KeyEvent;)J

    move-result-wide v0

    sget p0, LY0/a;->p:I

    sget-wide v2, LY0/a;->h:J

    invoke-static {v0, v1, v2, v3}, LY0/a;->a(JJ)Z

    move-result p0

    if-nez p0, :cond_1

    sget-wide v2, LY0/a;->k:J

    invoke-static {v0, v1, v2, v3}, LY0/a;->a(JJ)Z

    move-result p0

    if-nez p0, :cond_1

    sget-wide v2, LY0/a;->o:J

    invoke-static {v0, v1, v2, v3}, LY0/a;->a(JJ)Z

    move-result p0

    if-nez p0, :cond_1

    sget-wide v2, LY0/a;->j:J

    invoke-static {v0, v1, v2, v3}, LY0/a;->a(JJ)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static h(LH0/q;LV/Q0;LV/v0;ZZLV/n;LW/i;ZLT/r;)LH0/q;
    .locals 12

    sget v0, LT/D;->a:F

    sget-object v0, LV/v0;->I:LV/v0;

    sget-object v1, LH0/n;->a:LH0/n;

    move-object v6, p2

    if-ne v6, v0, :cond_0

    sget-object v0, LT/S;->c:LT/S;

    invoke-static {v1, v0}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v0

    :goto_0
    move-object v1, p0

    goto :goto_1

    :cond_0
    sget-object v0, LT/S;->b:LT/S;

    invoke-static {v1, v0}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v0

    goto :goto_0

    :goto_1
    invoke-interface {p0, v0}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    new-instance v1, Landroidx/compose/foundation/ScrollingContainerElement;

    const/4 v4, 0x0

    move-object v2, v1

    move-object/from16 v3, p8

    move-object/from16 v5, p5

    move-object v6, p2

    move-object v7, p1

    move-object/from16 v8, p6

    move v9, p3

    move/from16 v10, p4

    move/from16 v11, p7

    invoke-direct/range {v2 .. v11}, Landroidx/compose/foundation/ScrollingContainerElement;-><init>(LT/r;LV/c;LV/n;LV/v0;LV/Q0;LW/i;ZZZ)V

    invoke-interface {v0, v1}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    return-object v0
.end method
