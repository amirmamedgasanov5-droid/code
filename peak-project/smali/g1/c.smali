.class public final Lg1/c;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/z;
.implements Lg1/p;
.implements Lg1/B0;
.implements Lg1/x0;
.implements Lf1/d;
.implements Lf1/e;
.implements Lg1/v0;
.implements Lg1/y;
.implements Lg1/q;
.implements LM0/e;
.implements LM0/q;
.implements LM0/s;
.implements Lg1/t0;
.implements LL0/b;


# instance fields
.field public W:LH0/o;

.field public X:Lf1/a;

.field public Y:Ljava/util/HashSet;


# virtual methods
.method public final C()LO3/B4;
    .locals 1

    iget-object v0, p0, Lg1/c;->X:Lf1/a;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lf1/b;->a:Lf1/b;

    :goto_0
    return-object v0
.end method

.method public final C0(Lg1/j0;)V
    .locals 4

    iget-object p1, p0, Lg1/c;->W:LH0/o;

    const-string v0, "null cannot be cast to non-null type androidx.compose.ui.layout.OnGloballyPositionedModifier"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lb0/e;

    iget-boolean v0, p1, Lb0/e;->a:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p1, Lb0/e;->a:Z

    iget-object p1, p1, Lb0/e;->b:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LB4/d;

    sget-object v3, Lx4/n;->a:Lx4/n;

    invoke-interface {v2, v3}, LB4/d;->y(Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    :cond_1
    return-void
.end method

.method public final G0(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object p1, p0, Lg1/c;->W:LH0/o;

    const-string v0, "null cannot be cast to non-null type androidx.compose.ui.layout.ParentDataModifier"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, LQ/m;

    return-object p1
.end method

.method public final H0()V
    .locals 0

    invoke-static {p0}, Lg1/f;->m(Lg1/p;)V

    return-void
.end method

.method public final I0()V
    .locals 2

    iget-object v0, p0, Lg1/c;->W:LH0/o;

    const-string v1, "null cannot be cast to non-null type androidx.compose.ui.input.pointer.PointerInputModifier"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, La1/x;

    iget-object v0, v0, La1/x;->d:LI0/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final M0(Le1/v;)V
    .locals 0

    return-void
.end method

.method public final N(Lg1/Q;Le1/K;I)I
    .locals 5

    iget-object v0, p0, Lg1/c;->W:LH0/o;

    const-string v1, "null cannot be cast to non-null type androidx.compose.ui.layout.LayoutModifier"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Le1/x;

    new-instance v1, Le1/j;

    sget-object v2, Le1/O;->J:Le1/O;

    sget-object v3, Le1/P;->I:Le1/P;

    const/4 v4, 0x1

    invoke-direct {v1, p2, v2, v3, v4}, Le1/j;-><init>(Le1/K;Ljava/lang/Enum;Ljava/lang/Enum;I)V

    const/4 p2, 0x7

    const/4 v2, 0x0

    invoke-static {v2, p3, p2}, LD1/b;->b(III)J

    move-result-wide p2

    new-instance v2, Le1/u;

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v3

    invoke-direct {v2, p1, v3}, Le1/u;-><init>(Le1/q;LD1/m;)V

    invoke-interface {v0, v2, v1, p2, p3}, Le1/x;->m(Le1/N;Le1/K;J)Le1/M;

    move-result-object p1

    invoke-interface {p1}, Le1/M;->a()I

    move-result p1

    return p1
.end method

.method public final O(Lo1/j;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lg1/c;->W:LH0/o;

    const-string v3, "null cannot be cast to non-null type androidx.compose.ui.semantics.SemanticsModifier"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lo1/k;

    invoke-interface {v2}, Lo1/k;->d()Lo1/j;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type androidx.compose.ui.semantics.SemanticsConfiguration"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v3, v2, Lo1/j;->L:Z

    const/4 v4, 0x1

    if-eqz v3, :cond_0

    iput-boolean v4, v1, Lo1/j;->L:Z

    :cond_0
    iget-boolean v3, v2, Lo1/j;->M:Z

    if-eqz v3, :cond_1

    iput-boolean v4, v1, Lo1/j;->M:Z

    :cond_1
    iget-object v2, v2, Lo1/j;->I:LO/L;

    iget-object v3, v2, LO/L;->b:[Ljava/lang/Object;

    iget-object v4, v2, LO/L;->c:[Ljava/lang/Object;

    iget-object v2, v2, LO/L;->a:[J

    array-length v5, v2

    add-int/lit8 v5, v5, -0x2

    if-ltz v5, :cond_9

    const/4 v7, 0x0

    :goto_0
    aget-wide v8, v2, v7

    not-long v10, v8

    const/4 v12, 0x7

    shl-long/2addr v10, v12

    and-long/2addr v10, v8

    const-wide v12, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v10, v12

    cmp-long v10, v10, v12

    if-eqz v10, :cond_8

    sub-int v10, v7, v5

    not-int v10, v10

    ushr-int/lit8 v10, v10, 0x1f

    const/16 v11, 0x8

    rsub-int/lit8 v10, v10, 0x8

    const/4 v12, 0x0

    :goto_1
    if-ge v12, v10, :cond_7

    const-wide/16 v13, 0xff

    and-long/2addr v13, v8

    const-wide/16 v15, 0x80

    cmp-long v13, v13, v15

    if-gez v13, :cond_6

    shl-int/lit8 v13, v7, 0x3

    add-int/2addr v13, v12

    aget-object v14, v3, v13

    aget-object v13, v4, v13

    check-cast v14, Lo1/w;

    iget-object v15, v1, Lo1/j;->I:LO/L;

    invoke-virtual {v15, v14}, LO/L;->b(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_2

    invoke-virtual {v15, v14, v13}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_2

    :cond_2
    instance-of v6, v13, Lo1/a;

    if-eqz v6, :cond_5

    invoke-virtual {v15, v14}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    const-string v11, "null cannot be cast to non-null type androidx.compose.ui.semantics.AccessibilityAction<*>"

    invoke-static {v6, v11}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Lo1/a;

    new-instance v11, Lo1/a;

    iget-object v0, v6, Lo1/a;->a:Ljava/lang/String;

    if-nez v0, :cond_3

    move-object v0, v13

    check-cast v0, Lo1/a;

    iget-object v0, v0, Lo1/a;->a:Ljava/lang/String;

    :cond_3
    iget-object v6, v6, Lo1/a;->b:Lx4/c;

    if-nez v6, :cond_4

    check-cast v13, Lo1/a;

    iget-object v6, v13, Lo1/a;->b:Lx4/c;

    :cond_4
    invoke-direct {v11, v0, v6}, Lo1/a;-><init>(Ljava/lang/String;Lx4/c;)V

    invoke-virtual {v15, v14, v11}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_5
    :goto_2
    const/16 v0, 0x8

    goto :goto_3

    :cond_6
    move v0, v11

    :goto_3
    shr-long/2addr v8, v0

    add-int/lit8 v12, v12, 0x1

    move v11, v0

    move-object/from16 v0, p0

    goto :goto_1

    :cond_7
    move v0, v11

    if-ne v10, v0, :cond_9

    :cond_8
    if-eq v7, v5, :cond_9

    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, p0

    goto :goto_0

    :cond_9
    return-void
.end method

.method public final P0(La1/j;La1/k;J)V
    .locals 9

    iget-object p3, p0, Lg1/c;->W:LH0/o;

    const-string p4, "null cannot be cast to non-null type androidx.compose.ui.input.pointer.PointerInputModifier"

    invoke-static {p3, p4}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p3, La1/x;

    iget-object p3, p3, La1/x;->d:LI0/a;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p4, p1, La1/j;->a:Ljava/lang/Object;

    invoke-interface {p4}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x1

    if-ge v2, v0, :cond_1

    invoke-interface {p4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La1/r;

    invoke-static {v4}, La1/q;->a(La1/r;)Z

    move-result v5

    if-nez v5, :cond_0

    invoke-static {v4}, La1/q;->c(La1/r;)Z

    move-result v4

    if-nez v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    move v0, v3

    :goto_1
    if-eqz v0, :cond_4

    invoke-interface {p4}, Ljava/util/Collection;->size()I

    move-result v2

    move v4, v1

    :goto_2
    if-ge v4, v2, :cond_3

    invoke-interface {p4, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La1/r;

    invoke-virtual {v5}, La1/r;->b()Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_3

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_3
    move v2, v3

    goto :goto_4

    :cond_4
    :goto_3
    move v2, v1

    :goto_4
    iget-object v4, p3, LI0/a;->L:Ljava/lang/Object;

    check-cast v4, La1/x;

    iget-boolean v5, v4, La1/x;->c:Z

    if-nez v5, :cond_8

    invoke-interface {p4}, Ljava/util/Collection;->size()I

    move-result v5

    move v6, v1

    :goto_5
    if-ge v6, v5, :cond_6

    invoke-interface {p4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La1/r;

    invoke-static {v7}, La1/q;->a(La1/r;)Z

    move-result v8

    if-nez v8, :cond_8

    invoke-static {v7}, La1/q;->c(La1/r;)Z

    move-result v7

    if-eqz v7, :cond_5

    goto :goto_6

    :cond_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    :cond_6
    if-eqz v2, :cond_7

    goto :goto_6

    :cond_7
    move v2, v1

    goto :goto_7

    :cond_8
    :goto_6
    move v2, v3

    :goto_7
    iget-object v5, p3, LI0/a;->J:Ljava/lang/Object;

    check-cast v5, La1/v;

    sget-object v6, La1/v;->K:La1/v;

    sget-object v7, La1/k;->K:La1/k;

    if-eq v5, v6, :cond_d

    sget-object v5, La1/k;->I:La1/k;

    if-ne p2, v5, :cond_b

    if-eqz v2, :cond_b

    iput-object p1, p3, LI0/a;->K:Ljava/lang/Object;

    if-eqz v0, :cond_a

    iget-boolean v5, v4, La1/x;->c:Z

    if-eqz v5, :cond_9

    goto :goto_8

    :cond_9
    move v5, v1

    goto :goto_9

    :cond_a
    :goto_8
    move v5, v3

    :goto_9
    invoke-virtual {p3, p1, v5}, LI0/a;->g(La1/j;Z)V

    :cond_b
    sget-object v5, La1/k;->J:La1/k;

    if-ne p2, v5, :cond_c

    if-eqz v0, :cond_c

    iget-object v5, p3, LI0/a;->K:Ljava/lang/Object;

    check-cast v5, La1/j;

    invoke-virtual {p1, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c

    iget-boolean v5, v4, La1/x;->c:Z

    if-eqz v5, :cond_c

    invoke-interface {p4}, Ljava/util/Collection;->size()I

    move-result v5

    move v6, v1

    :goto_a
    if-ge v6, v5, :cond_c

    invoke-interface {p4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, La1/r;

    invoke-virtual {v8}, La1/r;->a()V

    add-int/lit8 v6, v6, 0x1

    goto :goto_a

    :cond_c
    if-ne p2, v7, :cond_d

    if-nez v2, :cond_d

    iget-object v2, p3, LI0/a;->K:Ljava/lang/Object;

    check-cast v2, La1/j;

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d

    invoke-virtual {p3, p1, v3}, LI0/a;->g(La1/j;Z)V

    :cond_d
    if-ne p2, v7, :cond_12

    invoke-interface {p4}, Ljava/util/Collection;->size()I

    move-result p2

    move v2, v1

    :goto_b
    if-ge v2, p2, :cond_f

    invoke-interface {p4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La1/r;

    invoke-static {v3}, La1/q;->c(La1/r;)Z

    move-result v3

    if-nez v3, :cond_e

    goto :goto_c

    :cond_e
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_f
    sget-object p2, La1/v;->I:La1/v;

    iput-object p2, p3, LI0/a;->J:Ljava/lang/Object;

    iput-boolean v1, v4, La1/x;->c:Z

    const/4 p2, 0x0

    iput-object p2, p3, LI0/a;->K:Ljava/lang/Object;

    :goto_c
    iget-object p2, p3, LI0/a;->K:Ljava/lang/Object;

    check-cast p2, La1/j;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_12

    if-eqz v0, :cond_12

    invoke-interface {p4}, Ljava/util/Collection;->size()I

    move-result p2

    move v0, v1

    :goto_d
    if-ge v0, p2, :cond_11

    invoke-interface {p4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La1/r;

    invoke-virtual {v2}, La1/r;->b()Z

    move-result v2

    if-eqz v2, :cond_10

    iget-boolean p2, v4, La1/x;->c:Z

    if-nez p2, :cond_11

    invoke-virtual {p3, p1}, LI0/a;->u(La1/j;)V

    goto :goto_f

    :cond_10
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    :cond_11
    invoke-interface {p4}, Ljava/util/Collection;->size()I

    move-result p1

    :goto_e
    if-ge v1, p1, :cond_12

    invoke-interface {p4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, La1/r;

    invoke-virtual {p2}, La1/r;->a()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    :cond_12
    :goto_f
    return-void
.end method

.method public final U()Z
    .locals 2

    iget-object v0, p0, Lg1/c;->W:LH0/o;

    const-string v1, "null cannot be cast to non-null type androidx.compose.ui.input.pointer.PointerInputModifier"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, La1/x;

    iget-object v0, v0, La1/x;->d:LI0/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x1

    return v0
.end method

.method public final W0(LM0/u;)V
    .locals 1

    iget-object p1, p0, Lg1/c;->W:LH0/o;

    const-string v0, "onFocusEvent called on wrong node"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1
.end method

.method public final Z(Lg1/Q;Le1/K;I)I
    .locals 5

    iget-object v0, p0, Lg1/c;->W:LH0/o;

    const-string v1, "null cannot be cast to non-null type androidx.compose.ui.layout.LayoutModifier"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Le1/x;

    new-instance v1, Le1/j;

    sget-object v2, Le1/O;->I:Le1/O;

    sget-object v3, Le1/P;->I:Le1/P;

    const/4 v4, 0x1

    invoke-direct {v1, p2, v2, v3, v4}, Le1/j;-><init>(Le1/K;Ljava/lang/Enum;Ljava/lang/Enum;I)V

    const/4 p2, 0x7

    const/4 v2, 0x0

    invoke-static {v2, p3, p2}, LD1/b;->b(III)J

    move-result-wide p2

    new-instance v2, Le1/u;

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v3

    invoke-direct {v2, p1, v3}, Le1/u;-><init>(Le1/q;LD1/m;)V

    invoke-interface {v0, v2, v1, p2, p3}, Le1/x;->m(Le1/N;Le1/K;J)Le1/M;

    move-result-object p1

    invoke-interface {p1}, Le1/M;->a()I

    move-result p1

    return p1
.end method

.method public final a()J
    .locals 2

    const/16 v0, 0x80

    invoke-static {p0, v0}, Lg1/f;->v(Lg1/m;I)Lg1/j0;

    move-result-object v0

    iget-wide v0, v0, Le1/X;->K:J

    invoke-static {v0, v1}, LO3/C;->a(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public final a0(J)V
    .locals 0

    return-void
.end method

.method public final c()V
    .locals 1

    iget-object v0, p0, Lg1/c;->W:LH0/o;

    instance-of v0, v0, La1/x;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lg1/c;->v0()V

    :cond_0
    return-void
.end method

.method public final c1()V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lg1/c;->k1(Z)V

    return-void
.end method

.method public final d1()V
    .locals 0

    invoke-virtual {p0}, Lg1/c;->l1()V

    return-void
.end method

.method public final g0(Lg1/Q;Le1/K;I)I
    .locals 5

    iget-object v0, p0, Lg1/c;->W:LH0/o;

    const-string v1, "null cannot be cast to non-null type androidx.compose.ui.layout.LayoutModifier"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Le1/x;

    new-instance v1, Le1/j;

    sget-object v2, Le1/O;->J:Le1/O;

    sget-object v3, Le1/P;->J:Le1/P;

    const/4 v4, 0x1

    invoke-direct {v1, p2, v2, v3, v4}, Le1/j;-><init>(Le1/K;Ljava/lang/Enum;Ljava/lang/Enum;I)V

    const/16 p2, 0xd

    const/4 v2, 0x0

    invoke-static {p3, v2, p2}, LD1/b;->b(III)J

    move-result-wide p2

    new-instance v2, Le1/u;

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v3

    invoke-direct {v2, p1, v3}, Le1/u;-><init>(Le1/q;LD1/m;)V

    invoke-interface {v0, v2, v1, p2, p3}, Le1/x;->m(Le1/N;Le1/K;J)Le1/M;

    move-result-object p1

    invoke-interface {p1}, Le1/M;->b()I

    move-result p1

    return p1
.end method

.method public final getLayoutDirection()LD1/m;
    .locals 1

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v0

    iget-object v0, v0, Lg1/I;->g0:LD1/m;

    return-object v0
.end method

.method public final j()LD1/c;
    .locals 1

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v0

    iget-object v0, v0, Lg1/I;->f0:LD1/c;

    return-object v0
.end method

.method public final k1(Z)V
    .locals 5

    iget-boolean v0, p0, LH0/p;->V:Z

    if-nez v0, :cond_0

    const-string v0, "initializeModifier called on unattached node"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lg1/c;->W:LH0/o;

    iget v1, p0, LH0/p;->K:I

    and-int/lit8 v1, v1, 0x20

    if-eqz v1, :cond_4

    instance-of v1, v0, LY/Q;

    if-eqz v1, :cond_2

    new-instance v1, Lg1/b;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lg1/b;-><init>(Lg1/c;I)V

    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v2

    check-cast v2, Lh1/v;

    iget-object v2, v2, Lh1/v;->d1:LO/H;

    invoke-virtual {v2, v1}, LO/H;->f(Ljava/lang/Object;)I

    move-result v3

    if-ltz v3, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v2, v1}, LO/H;->a(Ljava/lang/Object;)V

    :cond_2
    :goto_0
    instance-of v1, v0, LY/Q;

    if-eqz v1, :cond_4

    move-object v1, v0

    check-cast v1, LY/Q;

    iget-object v2, p0, Lg1/c;->X:Lf1/a;

    sget-object v3, LY/c;->c:Lf1/f;

    if-eqz v2, :cond_3

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2, v3}, Lf1/a;->a(Lf1/f;)Z

    move-result v4

    if-eqz v4, :cond_3

    iput-object v1, v2, Lf1/a;->a:LY/Q;

    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v1

    check-cast v1, Lh1/v;

    invoke-virtual {v1}, Lh1/v;->getModifierLocalManager()Lf1/c;

    move-result-object v1

    iget-object v2, v1, Lf1/c;->b:Lx0/b;

    invoke-virtual {v2, p0}, Lx0/b;->b(Ljava/lang/Object;)V

    iget-object v2, v1, Lf1/c;->c:Lx0/b;

    invoke-virtual {v2, v3}, Lx0/b;->b(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lf1/c;->a()V

    goto :goto_1

    :cond_3
    new-instance v2, Lf1/a;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v1, v2, Lf1/a;->a:LY/Q;

    iput-object v2, p0, Lg1/c;->X:Lf1/a;

    invoke-static {p0}, Lg1/f;->d(Lg1/c;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v2

    check-cast v2, Lh1/v;

    invoke-virtual {v2}, Lh1/v;->getModifierLocalManager()Lf1/c;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v2, Lf1/c;->b:Lx0/b;

    invoke-virtual {v1, p0}, Lx0/b;->b(Ljava/lang/Object;)V

    iget-object v1, v2, Lf1/c;->c:Lx0/b;

    invoke-virtual {v1, v3}, Lx0/b;->b(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lf1/c;->a()V

    :cond_4
    :goto_1
    iget v1, p0, LH0/p;->K:I

    and-int/lit8 v1, v1, 0x4

    const/4 v2, 0x2

    if-eqz v1, :cond_5

    if-nez p1, :cond_5

    invoke-static {p0, v2}, Lg1/f;->v(Lg1/m;I)Lg1/j0;

    move-result-object v1

    invoke-virtual {v1}, Lg1/j0;->A1()V

    :cond_5
    iget v1, p0, LH0/p;->K:I

    and-int/2addr v1, v2

    if-eqz v1, :cond_7

    invoke-static {p0}, Lg1/f;->d(Lg1/c;)Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, p0, LH0/p;->P:Lg1/j0;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    move-object v3, v1

    check-cast v3, Lg1/B;

    invoke-virtual {v3, p0}, Lg1/B;->V1(Lg1/z;)V

    iget-object v1, v1, Lg1/j0;->q0:Lg1/r0;

    if-eqz v1, :cond_6

    check-cast v1, Lh1/v0;

    invoke-virtual {v1}, Lh1/v0;->invalidate()V

    :cond_6
    if-nez p1, :cond_7

    invoke-static {p0, v2}, Lg1/f;->v(Lg1/m;I)Lg1/j0;

    move-result-object p1

    invoke-virtual {p1}, Lg1/j0;->A1()V

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p1

    invoke-virtual {p1}, Lg1/I;->D()V

    :cond_7
    instance-of p1, v0, La0/p;

    if-eqz p1, :cond_8

    move-object p1, v0

    check-cast p1, La0/p;

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v1

    iget-object p1, p1, La0/p;->a:La0/s;

    iput-object v1, p1, La0/s;->k:Lg1/I;

    :cond_8
    iget p1, p0, LH0/p;->K:I

    and-int/lit16 p1, p1, 0x100

    if-eqz p1, :cond_9

    instance-of p1, v0, Lb0/e;

    if-eqz p1, :cond_9

    invoke-static {p0}, Lg1/f;->d(Lg1/c;)Z

    move-result p1

    if-eqz p1, :cond_9

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p1

    invoke-virtual {p1}, Lg1/I;->D()V

    :cond_9
    iget p1, p0, LH0/p;->K:I

    and-int/lit8 v1, p1, 0x10

    if-eqz v1, :cond_a

    instance-of v1, v0, La1/x;

    if-eqz v1, :cond_a

    check-cast v0, La1/x;

    iget-object v0, v0, La1/x;->d:LI0/a;

    iget-object v1, p0, LH0/p;->P:Lg1/j0;

    iput-object v1, v0, LI0/a;->I:Ljava/lang/Object;

    :cond_a
    and-int/lit8 p1, p1, 0x8

    if-eqz p1, :cond_b

    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object p1

    check-cast p1, Lh1/v;

    invoke-virtual {p1}, Lh1/v;->z()V

    :cond_b
    return-void
.end method

.method public final l1()V
    .locals 4

    iget-boolean v0, p0, LH0/p;->V:Z

    if-nez v0, :cond_0

    const-string v0, "unInitializeModifier called on unattached node"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lg1/c;->W:LH0/o;

    iget v1, p0, LH0/p;->K:I

    and-int/lit8 v1, v1, 0x20

    if-eqz v1, :cond_2

    instance-of v1, v0, LY/Q;

    if-eqz v1, :cond_1

    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v1

    check-cast v1, Lh1/v;

    invoke-virtual {v1}, Lh1/v;->getModifierLocalManager()Lf1/c;

    move-result-object v1

    move-object v2, v0

    check-cast v2, LY/Q;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v1, Lf1/c;->d:Lx0/b;

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v3

    invoke-virtual {v2, v3}, Lx0/b;->b(Ljava/lang/Object;)V

    iget-object v2, v1, Lf1/c;->e:Lx0/b;

    sget-object v3, LY/c;->c:Lf1/f;

    invoke-virtual {v2, v3}, Lx0/b;->b(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lf1/c;->a()V

    :cond_1
    instance-of v1, v0, LY/Q;

    if-eqz v1, :cond_2

    check-cast v0, LY/Q;

    sget-object v1, Lg1/f;->a:Lg1/d;

    invoke-virtual {v0, v1}, LY/Q;->e(Lf1/e;)V

    :cond_2
    iget v0, p0, LH0/p;->K:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_3

    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v0

    check-cast v0, Lh1/v;

    invoke-virtual {v0}, Lh1/v;->z()V

    :cond_3
    return-void
.end method

.method public final m(Le1/N;Le1/K;J)Le1/M;
    .locals 2

    iget-object v0, p0, Lg1/c;->W:LH0/o;

    const-string v1, "null cannot be cast to non-null type androidx.compose.ui.layout.LayoutModifier"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Le1/x;

    invoke-interface {v0, p1, p2, p3, p4}, Le1/x;->m(Le1/N;Le1/K;J)Le1/M;

    move-result-object p1

    return-object p1
.end method

.method public final m0(Lg1/K;)V
    .locals 2

    iget-object v0, p0, Lg1/c;->W:LH0/o;

    const-string v1, "null cannot be cast to non-null type androidx.compose.ui.draw.DrawModifier"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, LT/e0;

    iget-object v0, v0, LT/e0;->a:LT/c0;

    invoke-interface {v0, p1}, LT/c0;->c(Lg1/K;)V

    return-void
.end method

.method public final m1()V
    .locals 4

    iget-boolean v0, p0, LH0/p;->V:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lg1/c;->Y:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v0

    check-cast v0, Lh1/v;

    invoke-virtual {v0}, Lh1/v;->getSnapshotObserver()Lg1/u0;

    move-result-object v0

    sget-object v1, Lg1/e;->J:Lg1/e;

    new-instance v2, Lg1/b;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, Lg1/b;-><init>(Lg1/c;I)V

    invoke-virtual {v0, p0, v1, v2}, Lg1/u0;->a(Lg1/t0;LK4/c;LK4/a;)V

    :cond_0
    return-void
.end method

.method public final p0(Lg1/Q;Le1/K;I)I
    .locals 5

    iget-object v0, p0, Lg1/c;->W:LH0/o;

    const-string v1, "null cannot be cast to non-null type androidx.compose.ui.layout.LayoutModifier"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Le1/x;

    new-instance v1, Le1/j;

    sget-object v2, Le1/O;->I:Le1/O;

    sget-object v3, Le1/P;->J:Le1/P;

    const/4 v4, 0x1

    invoke-direct {v1, p2, v2, v3, v4}, Le1/j;-><init>(Le1/K;Ljava/lang/Enum;Ljava/lang/Enum;I)V

    const/16 p2, 0xd

    const/4 v2, 0x0

    invoke-static {p3, v2, p2}, LD1/b;->b(III)J

    move-result-wide p2

    new-instance v2, Le1/u;

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v3

    invoke-direct {v2, p1, v3}, Le1/u;-><init>(Le1/q;LD1/m;)V

    invoke-interface {v0, v2, v1, p2, p3}, Le1/x;->m(Le1/N;Le1/K;J)Le1/M;

    move-result-object p1

    invoke-interface {p1}, Le1/M;->b()I

    move-result p1

    return p1
.end method

.method public final q(Lf1/f;)Ljava/lang/Object;
    .locals 9

    iget-object v0, p0, Lg1/c;->Y:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, LH0/p;->I:LH0/p;

    iget-boolean v0, v0, LH0/p;->V:Z

    if-nez v0, :cond_0

    const-string v0, "visitAncestors called on an unattached node"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, LH0/p;->I:LH0/p;

    iget-object v0, v0, LH0/p;->M:LH0/p;

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_b

    iget-object v2, v1, Lg1/I;->m0:Lg1/f0;

    iget-object v2, v2, Lg1/f0;->f:LH0/p;

    iget v2, v2, LH0/p;->L:I

    and-int/lit8 v2, v2, 0x20

    const/4 v3, 0x0

    if-eqz v2, :cond_9

    :goto_1
    if-eqz v0, :cond_9

    iget v2, v0, LH0/p;->K:I

    and-int/lit8 v2, v2, 0x20

    if-eqz v2, :cond_8

    move-object v2, v0

    move-object v4, v3

    :goto_2
    if-eqz v2, :cond_8

    instance-of v5, v2, Lf1/d;

    if-eqz v5, :cond_1

    check-cast v2, Lf1/d;

    invoke-interface {v2}, Lf1/d;->C()LO3/B4;

    move-result-object v5

    invoke-virtual {v5, p1}, LO3/B4;->a(Lf1/f;)Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v2}, Lf1/d;->C()LO3/B4;

    move-result-object v0

    invoke-virtual {v0, p1}, LO3/B4;->b(Lf1/f;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_1
    iget v5, v2, LH0/p;->K:I

    and-int/lit8 v5, v5, 0x20

    if-eqz v5, :cond_7

    instance-of v5, v2, Lg1/n;

    if-eqz v5, :cond_7

    move-object v5, v2

    check-cast v5, Lg1/n;

    iget-object v5, v5, Lg1/n;->X:LH0/p;

    const/4 v6, 0x0

    :goto_3
    const/4 v7, 0x1

    if-eqz v5, :cond_6

    iget v8, v5, LH0/p;->K:I

    and-int/lit8 v8, v8, 0x20

    if-eqz v8, :cond_5

    add-int/lit8 v6, v6, 0x1

    if-ne v6, v7, :cond_2

    move-object v2, v5

    goto :goto_4

    :cond_2
    if-nez v4, :cond_3

    new-instance v4, Lx0/b;

    const/16 v7, 0x10

    new-array v7, v7, [LH0/p;

    invoke-direct {v4, v7}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_3
    if-eqz v2, :cond_4

    invoke-virtual {v4, v2}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v2, v3

    :cond_4
    invoke-virtual {v4, v5}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_5
    :goto_4
    iget-object v5, v5, LH0/p;->N:LH0/p;

    goto :goto_3

    :cond_6
    if-ne v6, v7, :cond_7

    goto :goto_2

    :cond_7
    invoke-static {v4}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v2

    goto :goto_2

    :cond_8
    iget-object v0, v0, LH0/p;->M:LH0/p;

    goto :goto_1

    :cond_9
    invoke-virtual {v1}, Lg1/I;->u()Lg1/I;

    move-result-object v1

    if-eqz v1, :cond_a

    iget-object v0, v1, Lg1/I;->m0:Lg1/f0;

    if-eqz v0, :cond_a

    iget-object v0, v0, Lg1/f0;->e:Lg1/D0;

    goto :goto_0

    :cond_a
    move-object v0, v3

    goto/16 :goto_0

    :cond_b
    iget-object p1, p1, Lf1/f;->a:LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final r0()Z
    .locals 1

    iget-boolean v0, p0, LH0/p;->V:Z

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lg1/c;->W:LH0/o;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final v0()V
    .locals 11

    iget-object v0, p0, Lg1/c;->W:LH0/o;

    const-string v1, "null cannot be cast to non-null type androidx.compose.ui.input.pointer.PointerInputModifier"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, La1/x;

    iget-object v0, v0, La1/x;->d:LI0/a;

    iget-object v1, v0, LI0/a;->J:Ljava/lang/Object;

    check-cast v1, La1/v;

    sget-object v2, La1/v;->J:La1/v;

    if-ne v1, v2, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    new-instance v1, La1/w;

    iget-object v2, v0, LI0/a;->L:Ljava/lang/Object;

    check-cast v2, La1/x;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, La1/w;-><init>(La1/x;I)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-wide v3, v5

    invoke-static/range {v3 .. v10}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/MotionEvent;->setSource(I)V

    invoke-virtual {v1, v3}, La1/w;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v3}, Landroid/view/MotionEvent;->recycle()V

    sget-object v1, La1/v;->I:La1/v;

    iput-object v1, v0, LI0/a;->J:Ljava/lang/Object;

    iput-boolean v4, v2, La1/x;->c:Z

    const/4 v1, 0x0

    iput-object v1, v0, LI0/a;->K:Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final y(LM0/n;)V
    .locals 1

    iget-object p1, p0, Lg1/c;->W:LH0/o;

    const-string v0, "applyFocusProperties called on wrong node"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1
.end method
