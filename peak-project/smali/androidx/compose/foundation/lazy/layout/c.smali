.class public final Landroidx/compose/foundation/lazy/layout/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:Lb0/N;

.field public final synthetic J:LH0/q;

.field public final synthetic K:La0/l;

.field public final synthetic L:Lv0/Y;


# direct methods
.method public constructor <init>(Lb0/N;LH0/q;La0/l;Lv0/Y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/compose/foundation/lazy/layout/c;->I:Lb0/N;

    iput-object p2, p0, Landroidx/compose/foundation/lazy/layout/c;->J:LH0/q;

    iput-object p3, p0, Landroidx/compose/foundation/lazy/layout/c;->K:La0/l;

    iput-object p4, p0, Landroidx/compose/foundation/lazy/layout/c;->L:Lv0/Y;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    check-cast p1, LE0/d;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p3

    sget-object v0, Lv0/n;->a:Lv0/U;

    if-ne p3, v0, :cond_0

    new-instance p3, Lb0/F;

    new-instance v1, LX2/M0;

    iget-object v2, p0, Landroidx/compose/foundation/lazy/layout/c;->L:Lv0/Y;

    const/4 v3, 0x6

    invoke-direct {v1, v2, v3}, LX2/M0;-><init>(Lv0/Y;I)V

    invoke-direct {p3, p1, v1}, Lb0/F;-><init>(LE0/d;LX2/M0;)V

    invoke-virtual {p2, p3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_0
    check-cast p3, Lb0/F;

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_1

    new-instance p1, Le1/h0;

    new-instance v1, Lo0/p;

    invoke-direct {v1, p3}, Lo0/p;-><init>(Lb0/F;)V

    invoke-direct {p1, v1}, Le1/h0;-><init>(Le1/j0;)V

    invoke-virtual {p2, p1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    check-cast p1, Le1/h0;

    iget-object v7, p0, Landroidx/compose/foundation/lazy/layout/c;->I:Lb0/N;

    const/4 v8, 0x0

    if-eqz v7, :cond_c

    const v1, 0x67eb8deb

    invoke-virtual {p2, v1}, Lv0/r;->Z(I)V

    const v1, 0x34e696b7

    invoke-virtual {p2, v1}, Lv0/r;->Z(I)V

    sget-object v1, Lb0/b0;->a:Lb0/a0;

    if-eqz v1, :cond_2

    const v2, 0x5034f7f0

    invoke-virtual {p2, v2}, Lv0/r;->Z(I)V

    invoke-virtual {p2, v8}, Lv0/r;->p(Z)V

    move-object v5, v1

    goto :goto_1

    :cond_2
    const v1, 0x5035b7a1

    invoke-virtual {p2, v1}, Lv0/r;->Z(I)V

    sget-object v1, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->f:Lv0/U0;

    invoke-virtual {p2, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {p2, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_3

    if-ne v3, v0, :cond_6

    :cond_3
    const v2, 0x7f09004c

    invoke-virtual {v1, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lb0/Z;

    if-eqz v4, :cond_4

    check-cast v3, Lb0/Z;

    goto :goto_0

    :cond_4
    const/4 v3, 0x0

    :goto_0
    if-nez v3, :cond_5

    new-instance v3, Lb0/b;

    invoke-direct {v3, v1}, Lb0/b;-><init>(Landroid/view/View;)V

    invoke-virtual {v1, v2, v3}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :cond_5
    invoke-virtual {p2, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast v3, Lb0/Z;

    invoke-virtual {p2, v8}, Lv0/r;->p(Z)V

    move-object v5, v3

    :goto_1
    invoke-virtual {p2, v8}, Lv0/r;->p(Z)V

    filled-new-array {v7, p3, p1, v5}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {p2, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {p2, p3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    invoke-virtual {p2, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    invoke-virtual {p2, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_7

    if-ne v2, v0, :cond_8

    :cond_7
    new-instance v10, LI2/k;

    const/4 v6, 0x6

    move-object v1, v10

    move-object v2, v7

    move-object v3, p3

    move-object v4, p1

    invoke-direct/range {v1 .. v6}, LI2/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {p2, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v2, v10

    :cond_8
    check-cast v2, LK4/c;

    const/4 v1, 0x4

    invoke-static {v9, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    array-length v3, v1

    move v4, v8

    move v5, v4

    :goto_2
    if-ge v4, v3, :cond_9

    aget-object v6, v1, v4

    invoke-virtual {p2, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v5, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_9
    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v5, :cond_a

    if-ne v1, v0, :cond_b

    :cond_a
    new-instance v1, Lv0/F;

    invoke-direct {v1, v2}, Lv0/F;-><init>(LK4/c;)V

    invoke-virtual {p2, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    invoke-virtual {p2, v8}, Lv0/r;->p(Z)V

    goto :goto_3

    :cond_c
    const v1, 0x67f47fcd

    invoke-virtual {p2, v1}, Lv0/r;->Z(I)V

    invoke-virtual {p2, v8}, Lv0/r;->p(Z)V

    :goto_3
    sget v1, Lb0/O;->a:I

    iget-object v1, p0, Landroidx/compose/foundation/lazy/layout/c;->J:LH0/q;

    if-eqz v7, :cond_e

    new-instance v2, Landroidx/compose/foundation/lazy/layout/TraversablePrefetchStateModifierElement;

    invoke-direct {v2, v7}, Landroidx/compose/foundation/lazy/layout/TraversablePrefetchStateModifierElement;-><init>(Lb0/N;)V

    invoke-interface {v1, v2}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v2

    if-nez v2, :cond_d

    goto :goto_4

    :cond_d
    move-object v1, v2

    :cond_e
    :goto_4
    invoke-virtual {p2, p3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    iget-object v3, p0, Landroidx/compose/foundation/lazy/layout/c;->K:La0/l;

    invoke-virtual {p2, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v2, v4

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v2, :cond_f

    if-ne v4, v0, :cond_10

    :cond_f
    new-instance v4, LX2/f;

    const/4 v0, 0x2

    invoke-direct {v4, p3, v0, v3}, LX2/f;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p2, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    check-cast v4, LK4/e;

    const/16 p3, 0x8

    invoke-static {p1, v1, v4, p2, p3}, Le1/d0;->b(Le1/h0;LH0/q;LK4/e;Lv0/r;I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
