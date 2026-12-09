.class public abstract Lg1/f;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lg1/d;

.field public static final b:Lg1/p0;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, Lg1/d;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lg1/d;-><init>(I)V

    sput-object v0, Lg1/f;->a:Lg1/d;

    new-instance v0, Lg1/p0;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lg1/p0;-><init>(I)V

    sput-object v0, Lg1/f;->b:Lg1/p0;

    return-void
.end method

.method public static final A(Lg1/m;)Landroid/view/View;
    .locals 1

    move-object v0, p0

    check-cast v0, LH0/p;

    iget-object v0, v0, LH0/p;->I:LH0/p;

    iget-boolean v0, v0, LH0/p;->V:Z

    if-nez v0, :cond_0

    const-string v0, "Cannot get View because the Modifier node is not currently attached."

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p0

    invoke-static {p0}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    return-object p0
.end method

.method public static final B(Lg1/m;Ljava/lang/Object;LK4/c;)V
    .locals 10

    move-object v0, p0

    check-cast v0, LH0/p;

    iget-object v1, v0, LH0/p;->I:LH0/p;

    iget-boolean v1, v1, LH0/p;->V:Z

    if-nez v1, :cond_0

    const-string v1, "visitAncestors called on an unattached node"

    invoke-static {v1}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    iget-object v0, v0, LH0/p;->I:LH0/p;

    iget-object v0, v0, LH0/p;->M:LH0/p;

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_e

    iget-object v1, p0, Lg1/I;->m0:Lg1/f0;

    iget-object v1, v1, Lg1/f0;->f:LH0/p;

    iget v1, v1, LH0/p;->L:I

    const/high16 v2, 0x40000

    and-int/2addr v1, v2

    const/4 v3, 0x0

    if-eqz v1, :cond_c

    :goto_1
    if-eqz v0, :cond_c

    iget v1, v0, LH0/p;->K:I

    and-int/2addr v1, v2

    if-eqz v1, :cond_b

    move-object v1, v0

    move-object v4, v3

    :goto_2
    if-eqz v1, :cond_b

    instance-of v5, v1, Lg1/G0;

    const/4 v6, 0x1

    if-eqz v5, :cond_2

    check-cast v1, Lg1/G0;

    invoke-interface {v1}, Lg1/G0;->Q()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {p2, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    :cond_1
    if-nez v6, :cond_a

    return-void

    :cond_2
    iget v5, v1, LH0/p;->K:I

    and-int/2addr v5, v2

    const/4 v7, 0x0

    if-eqz v5, :cond_3

    move v5, v6

    goto :goto_3

    :cond_3
    move v5, v7

    :goto_3
    if-eqz v5, :cond_a

    instance-of v5, v1, Lg1/n;

    if-eqz v5, :cond_a

    move-object v5, v1

    check-cast v5, Lg1/n;

    iget-object v5, v5, Lg1/n;->X:LH0/p;

    move v8, v7

    :goto_4
    if-eqz v5, :cond_9

    iget v9, v5, LH0/p;->K:I

    and-int/2addr v9, v2

    if-eqz v9, :cond_4

    move v9, v6

    goto :goto_5

    :cond_4
    move v9, v7

    :goto_5
    if-eqz v9, :cond_8

    add-int/lit8 v8, v8, 0x1

    if-ne v8, v6, :cond_5

    move-object v1, v5

    goto :goto_6

    :cond_5
    if-nez v4, :cond_6

    new-instance v4, Lx0/b;

    const/16 v9, 0x10

    new-array v9, v9, [LH0/p;

    invoke-direct {v4, v9}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_6
    if-eqz v1, :cond_7

    invoke-virtual {v4, v1}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v1, v3

    :cond_7
    invoke-virtual {v4, v5}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_8
    :goto_6
    iget-object v5, v5, LH0/p;->N:LH0/p;

    goto :goto_4

    :cond_9
    if-ne v8, v6, :cond_a

    goto :goto_2

    :cond_a
    invoke-static {v4}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v1

    goto :goto_2

    :cond_b
    iget-object v0, v0, LH0/p;->M:LH0/p;

    goto :goto_1

    :cond_c
    invoke-virtual {p0}, Lg1/I;->u()Lg1/I;

    move-result-object p0

    if-eqz p0, :cond_d

    iget-object v0, p0, Lg1/I;->m0:Lg1/f0;

    if-eqz v0, :cond_d

    iget-object v0, v0, Lg1/f0;->e:Lg1/D0;

    goto/16 :goto_0

    :cond_d
    move-object v0, v3

    goto/16 :goto_0

    :cond_e
    return-void
.end method

.method public static final C(Lg1/G0;LK4/c;)V
    .locals 11

    move-object v0, p0

    check-cast v0, LH0/p;

    iget-object v1, v0, LH0/p;->I:LH0/p;

    iget-boolean v1, v1, LH0/p;->V:Z

    if-nez v1, :cond_0

    const-string v1, "visitAncestors called on an unattached node"

    invoke-static {v1}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    iget-object v0, v0, LH0/p;->I:LH0/p;

    iget-object v0, v0, LH0/p;->M:LH0/p;

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_e

    iget-object v2, v1, Lg1/I;->m0:Lg1/f0;

    iget-object v2, v2, Lg1/f0;->f:LH0/p;

    iget v2, v2, LH0/p;->L:I

    const/high16 v3, 0x40000

    and-int/2addr v2, v3

    const/4 v4, 0x0

    if-eqz v2, :cond_c

    :goto_1
    if-eqz v0, :cond_c

    iget v2, v0, LH0/p;->K:I

    and-int/2addr v2, v3

    if-eqz v2, :cond_b

    move-object v2, v0

    move-object v5, v4

    :goto_2
    if-eqz v2, :cond_b

    instance-of v6, v2, Lg1/G0;

    const/4 v7, 0x1

    if-eqz v6, :cond_2

    check-cast v2, Lg1/G0;

    invoke-interface {p0}, Lg1/G0;->Q()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v2}, Lg1/G0;->Q()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v6, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-static {p0, v2}, LH0/a;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {p1, v2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    :cond_1
    if-nez v7, :cond_a

    return-void

    :cond_2
    iget v6, v2, LH0/p;->K:I

    and-int/2addr v6, v3

    const/4 v8, 0x0

    if-eqz v6, :cond_3

    move v6, v7

    goto :goto_3

    :cond_3
    move v6, v8

    :goto_3
    if-eqz v6, :cond_a

    instance-of v6, v2, Lg1/n;

    if-eqz v6, :cond_a

    move-object v6, v2

    check-cast v6, Lg1/n;

    iget-object v6, v6, Lg1/n;->X:LH0/p;

    move v9, v8

    :goto_4
    if-eqz v6, :cond_9

    iget v10, v6, LH0/p;->K:I

    and-int/2addr v10, v3

    if-eqz v10, :cond_4

    move v10, v7

    goto :goto_5

    :cond_4
    move v10, v8

    :goto_5
    if-eqz v10, :cond_8

    add-int/lit8 v9, v9, 0x1

    if-ne v9, v7, :cond_5

    move-object v2, v6

    goto :goto_6

    :cond_5
    if-nez v5, :cond_6

    new-instance v5, Lx0/b;

    const/16 v10, 0x10

    new-array v10, v10, [LH0/p;

    invoke-direct {v5, v10}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_6
    if-eqz v2, :cond_7

    invoke-virtual {v5, v2}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v2, v4

    :cond_7
    invoke-virtual {v5, v6}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_8
    :goto_6
    iget-object v6, v6, LH0/p;->N:LH0/p;

    goto :goto_4

    :cond_9
    if-ne v9, v7, :cond_a

    goto :goto_2

    :cond_a
    invoke-static {v5}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v2

    goto :goto_2

    :cond_b
    iget-object v0, v0, LH0/p;->M:LH0/p;

    goto :goto_1

    :cond_c
    invoke-virtual {v1}, Lg1/I;->u()Lg1/I;

    move-result-object v1

    if-eqz v1, :cond_d

    iget-object v0, v1, Lg1/I;->m0:Lg1/f0;

    if-eqz v0, :cond_d

    iget-object v0, v0, Lg1/f0;->e:Lg1/D0;

    goto/16 :goto_0

    :cond_d
    move-object v0, v4

    goto/16 :goto_0

    :cond_e
    return-void
.end method

.method public static final D(Lg1/G0;LK4/c;)V
    .locals 12

    move-object v0, p0

    check-cast v0, LH0/p;

    iget-object v1, v0, LH0/p;->I:LH0/p;

    iget-boolean v1, v1, LH0/p;->V:Z

    if-nez v1, :cond_0

    const-string v1, "visitSubtreeIf called on an unattached node"

    invoke-static {v1}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    new-instance v1, Lx0/b;

    const/16 v2, 0x10

    new-array v3, v2, [LH0/p;

    invoke-direct {v1, v3}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iget-object v0, v0, LH0/p;->I:LH0/p;

    iget-object v3, v0, LH0/p;->N:LH0/p;

    if-nez v3, :cond_1

    invoke-static {v1, v0}, Lg1/f;->b(Lx0/b;LH0/p;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v1, v3}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_2
    :goto_0
    iget v0, v1, Lx0/b;->K:I

    if-eqz v0, :cond_e

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v1, v0}, Lx0/b;->l(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LH0/p;

    iget v3, v0, LH0/p;->L:I

    const/high16 v4, 0x40000

    and-int/2addr v3, v4

    if-eqz v3, :cond_d

    move-object v3, v0

    :goto_1
    if-eqz v3, :cond_d

    iget v5, v3, LH0/p;->K:I

    and-int/2addr v5, v4

    if-eqz v5, :cond_c

    const/4 v5, 0x0

    move-object v6, v3

    move-object v7, v5

    :goto_2
    if-eqz v6, :cond_c

    instance-of v8, v6, Lg1/G0;

    if-eqz v8, :cond_5

    check-cast v6, Lg1/G0;

    invoke-interface {p0}, Lg1/G0;->Q()Ljava/lang/Object;

    move-result-object v8

    invoke-interface {v6}, Lg1/G0;->Q()Ljava/lang/Object;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-static {p0, v6}, LH0/a;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {p1, v6}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lg1/F0;

    goto :goto_3

    :cond_3
    sget-object v6, Lg1/F0;->I:Lg1/F0;

    :goto_3
    sget-object v8, Lg1/F0;->K:Lg1/F0;

    if-ne v6, v8, :cond_4

    return-void

    :cond_4
    sget-object v8, Lg1/F0;->J:Lg1/F0;

    if-eq v6, v8, :cond_2

    goto :goto_6

    :cond_5
    iget v8, v6, LH0/p;->K:I

    and-int/2addr v8, v4

    if-eqz v8, :cond_b

    instance-of v8, v6, Lg1/n;

    if-eqz v8, :cond_b

    move-object v8, v6

    check-cast v8, Lg1/n;

    iget-object v8, v8, Lg1/n;->X:LH0/p;

    const/4 v9, 0x0

    :goto_4
    const/4 v10, 0x1

    if-eqz v8, :cond_a

    iget v11, v8, LH0/p;->K:I

    and-int/2addr v11, v4

    if-eqz v11, :cond_9

    add-int/lit8 v9, v9, 0x1

    if-ne v9, v10, :cond_6

    move-object v6, v8

    goto :goto_5

    :cond_6
    if-nez v7, :cond_7

    new-instance v7, Lx0/b;

    new-array v10, v2, [LH0/p;

    invoke-direct {v7, v10}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_7
    if-eqz v6, :cond_8

    invoke-virtual {v7, v6}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v6, v5

    :cond_8
    invoke-virtual {v7, v8}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_9
    :goto_5
    iget-object v8, v8, LH0/p;->N:LH0/p;

    goto :goto_4

    :cond_a
    if-ne v9, v10, :cond_b

    goto :goto_2

    :cond_b
    :goto_6
    invoke-static {v7}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v6

    goto :goto_2

    :cond_c
    iget-object v3, v3, LH0/p;->N:LH0/p;

    goto :goto_1

    :cond_d
    invoke-static {v1, v0}, Lg1/f;->b(Lx0/b;LH0/p;)V

    goto/16 :goto_0

    :cond_e
    return-void
.end method

.method public static final a(FZZ)J
    .locals 4

    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p0

    int-to-long v0, p0

    const-wide/16 v2, 0x0

    if-eqz p1, :cond_0

    const-wide/16 p0, 0x1

    goto :goto_0

    :cond_0
    move-wide p0, v2

    :goto_0
    if-eqz p2, :cond_1

    const-wide/16 v2, 0x2

    :cond_1
    or-long/2addr p0, v2

    const/16 p2, 0x20

    shl-long/2addr v0, p2

    const-wide v2, 0xffffffffL

    and-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method public static final b(Lx0/b;LH0/p;)V
    .locals 2

    invoke-static {p1}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p1

    invoke-virtual {p1}, Lg1/I;->y()Lx0/b;

    move-result-object p1

    iget v0, p1, Lx0/b;->K:I

    add-int/lit8 v0, v0, -0x1

    iget-object p1, p1, Lx0/b;->I:[Ljava/lang/Object;

    array-length v1, p1

    if-ge v0, v1, :cond_0

    :goto_0
    if-ltz v0, :cond_0

    aget-object v1, p1, v0

    check-cast v1, Lg1/I;

    iget-object v1, v1, Lg1/I;->m0:Lg1/f0;

    iget-object v1, v1, Lg1/f0;->f:LH0/p;

    invoke-virtual {p0, v1}, Lx0/b;->b(Ljava/lang/Object;)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static final c(Lg1/Q;Le1/l;)I
    .locals 4

    invoke-virtual {p0}, Lg1/Q;->W0()Lg1/Q;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Child of "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " cannot be null when calculating alignment line"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ld1/a;->b(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {p0}, Lg1/Q;->b1()Le1/M;

    move-result-object v1

    invoke-interface {v1}, Le1/M;->c()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const/high16 v2, -0x80000000

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lg1/Q;->b1()Le1/M;

    move-result-object p0

    invoke-interface {p0}, Le1/M;->c()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_2

    :cond_1
    invoke-virtual {v0, p1}, Lg1/Q;->A0(Le1/l;)I

    move-result v1

    if-ne v1, v2, :cond_2

    goto :goto_2

    :cond_2
    const/4 v2, 0x1

    iput-boolean v2, v0, Lg1/Q;->R:Z

    iput-boolean v2, p0, Lg1/Q;->S:Z

    invoke-virtual {p0}, Lg1/Q;->h1()V

    const/4 v2, 0x0

    iput-boolean v2, v0, Lg1/Q;->R:Z

    iput-boolean v2, p0, Lg1/Q;->S:Z

    instance-of p0, p1, Le1/l;

    if-eqz p0, :cond_3

    invoke-virtual {v0}, Lg1/Q;->d1()J

    move-result-wide p0

    const-wide v2, 0xffffffffL

    and-long/2addr p0, v2

    :goto_1
    long-to-int p0, p0

    add-int/2addr v1, p0

    move v2, v1

    goto :goto_2

    :cond_3
    invoke-virtual {v0}, Lg1/Q;->d1()J

    move-result-wide p0

    const/16 v0, 0x20

    shr-long/2addr p0, v0

    goto :goto_1

    :cond_4
    :goto_2
    return v2
.end method

.method public static final d(Lg1/c;)Z
    .locals 1

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p0

    iget-object p0, p0, Lg1/I;->m0:Lg1/f0;

    iget-object p0, p0, Lg1/f0;->e:Lg1/D0;

    const-string v0, "null cannot be cast to non-null type androidx.compose.ui.node.TailModifierNode"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean p0, p0, Lg1/D0;->W:Z

    return p0
.end method

.method public static final e(Lg1/m;I)LH0/p;
    .locals 3

    check-cast p0, LH0/p;

    iget-object p0, p0, LH0/p;->I:LH0/p;

    iget-object p0, p0, LH0/p;->N:LH0/p;

    const/4 v0, 0x0

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    iget v1, p0, LH0/p;->L:I

    and-int/2addr v1, p1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    if-eqz p0, :cond_4

    iget v1, p0, LH0/p;->K:I

    and-int/lit8 v2, v1, 0x2

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    and-int/2addr v1, p1

    if-eqz v1, :cond_3

    move-object v0, p0

    goto :goto_1

    :cond_3
    iget-object p0, p0, LH0/p;->N:LH0/p;

    goto :goto_0

    :cond_4
    :goto_1
    return-object v0
.end method

.method public static final f(Lx0/b;)LH0/p;
    .locals 1

    if-eqz p0, :cond_1

    iget v0, p0, Lx0/b;->K:I

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Lx0/b;->l(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, LH0/p;

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method

.method public static final g(LH0/p;)Lg1/z;
    .locals 2

    iget v0, p0, LH0/p;->K:I

    and-int/lit8 v0, v0, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    instance-of v0, p0, Lg1/z;

    if-eqz v0, :cond_0

    check-cast p0, Lg1/z;

    return-object p0

    :cond_0
    instance-of v0, p0, Lg1/n;

    if-eqz v0, :cond_3

    check-cast p0, Lg1/n;

    iget-object p0, p0, Lg1/n;->X:LH0/p;

    :goto_0
    if-eqz p0, :cond_3

    instance-of v0, p0, Lg1/z;

    if-eqz v0, :cond_1

    check-cast p0, Lg1/z;

    return-object p0

    :cond_1
    instance-of v0, p0, Lg1/n;

    if-eqz v0, :cond_2

    iget v0, p0, LH0/p;->K:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_2

    check-cast p0, Lg1/n;

    iget-object p0, p0, Lg1/n;->X:LH0/p;

    goto :goto_0

    :cond_2
    iget-object p0, p0, LH0/p;->N:LH0/p;

    goto :goto_0

    :cond_3
    return-object v1
.end method

.method public static final h(JJ)I
    .locals 5

    invoke-static {p0, p1}, Lg1/f;->q(J)Z

    move-result v0

    invoke-static {p2, p3}, Lg1/f;->q(J)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, -0x1

    if-eq v0, v1, :cond_1

    if-eqz v0, :cond_0

    move v2, v3

    :cond_0
    return v2

    :cond_1
    invoke-static {p0, p1}, Lg1/f;->l(J)F

    move-result v0

    invoke-static {p2, p3}, Lg1/f;->l(J)F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->signum(F)F

    move-result v0

    float-to-int v0, v0

    invoke-static {p0, p1}, Lg1/f;->l(J)F

    move-result v1

    invoke-static {p2, p3}, Lg1/f;->l(J)F

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v4, 0x0

    cmpg-float v1, v1, v4

    if-gez v1, :cond_2

    return v0

    :cond_2
    invoke-static {p0, p1}, Lg1/f;->p(J)Z

    move-result v1

    invoke-static {p2, p3}, Lg1/f;->p(J)Z

    move-result p2

    if-eq v1, p2, :cond_4

    invoke-static {p0, p1}, Lg1/f;->p(J)Z

    move-result p0

    if-eqz p0, :cond_3

    move v2, v3

    :cond_3
    return v2

    :cond_4
    return v0
.end method

.method public static final i(Lg1/l;Lv0/o0;)Ljava/lang/Object;
    .locals 1

    move-object v0, p0

    check-cast v0, LH0/p;

    iget-object v0, v0, LH0/p;->I:LH0/p;

    iget-boolean v0, v0, LH0/p;->V:Z

    if-nez v0, :cond_0

    const-string v0, "Cannot read CompositionLocal because the Modifier node is not currently attached."

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p0

    iget-object p0, p0, Lg1/I;->i0:Lv0/z;

    check-cast p0, LD0/k;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0, p1}, Lv0/b;->v(Lv0/l0;Lv0/o0;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final j(Lg1/G0;)Lg1/G0;
    .locals 10

    move-object v0, p0

    check-cast v0, LH0/p;

    iget-object v1, v0, LH0/p;->I:LH0/p;

    iget-boolean v1, v1, LH0/p;->V:Z

    if-nez v1, :cond_0

    const-string v1, "visitAncestors called on an unattached node"

    invoke-static {v1}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    iget-object v0, v0, LH0/p;->I:LH0/p;

    iget-object v0, v0, LH0/p;->M:LH0/p;

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v1

    :goto_0
    const/4 v2, 0x0

    if-eqz v1, :cond_b

    iget-object v3, v1, Lg1/I;->m0:Lg1/f0;

    iget-object v3, v3, Lg1/f0;->f:LH0/p;

    iget v3, v3, LH0/p;->L:I

    const/high16 v4, 0x40000

    and-int/2addr v3, v4

    if-eqz v3, :cond_9

    :goto_1
    if-eqz v0, :cond_9

    iget v3, v0, LH0/p;->K:I

    and-int/2addr v3, v4

    if-eqz v3, :cond_8

    move-object v3, v0

    move-object v5, v2

    :goto_2
    if-eqz v3, :cond_8

    instance-of v6, v3, Lg1/G0;

    if-eqz v6, :cond_1

    check-cast v3, Lg1/G0;

    invoke-interface {p0}, Lg1/G0;->Q()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v3}, Lg1/G0;->Q()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-static {p0, v3}, LH0/a;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    return-object v3

    :cond_1
    iget v6, v3, LH0/p;->K:I

    and-int/2addr v6, v4

    if-eqz v6, :cond_7

    instance-of v6, v3, Lg1/n;

    if-eqz v6, :cond_7

    move-object v6, v3

    check-cast v6, Lg1/n;

    iget-object v6, v6, Lg1/n;->X:LH0/p;

    const/4 v7, 0x0

    :goto_3
    const/4 v8, 0x1

    if-eqz v6, :cond_6

    iget v9, v6, LH0/p;->K:I

    and-int/2addr v9, v4

    if-eqz v9, :cond_5

    add-int/lit8 v7, v7, 0x1

    if-ne v7, v8, :cond_2

    move-object v3, v6

    goto :goto_4

    :cond_2
    if-nez v5, :cond_3

    new-instance v5, Lx0/b;

    const/16 v8, 0x10

    new-array v8, v8, [LH0/p;

    invoke-direct {v5, v8}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_3
    if-eqz v3, :cond_4

    invoke-virtual {v5, v3}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v3, v2

    :cond_4
    invoke-virtual {v5, v6}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_5
    :goto_4
    iget-object v6, v6, LH0/p;->N:LH0/p;

    goto :goto_3

    :cond_6
    if-ne v7, v8, :cond_7

    goto :goto_2

    :cond_7
    invoke-static {v5}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v3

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
    move-object v0, v2

    goto/16 :goto_0

    :cond_b
    return-object v2
.end method

.method public static final k(Le1/q;)Ljava/util/ArrayList;
    .locals 5

    const-string v0, "null cannot be cast to non-null type androidx.compose.ui.node.MeasureScopeWithLayoutNode"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lg1/Q;

    invoke-virtual {p0}, Lg1/Q;->a1()Lg1/I;

    move-result-object p0

    invoke-static {p0}, Lg1/f;->r(Lg1/I;)Z

    move-result v0

    invoke-virtual {p0}, Lg1/I;->o()Ljava/util/List;

    move-result-object p0

    new-instance v1, Ljava/util/ArrayList;

    check-cast p0, LO/F;

    iget-object v2, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v2, Lx0/b;

    iget v3, v2, Lx0/b;->K:I

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    iget v2, v2, Lx0/b;->K:I

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    invoke-virtual {p0, v3}, LO/F;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lg1/I;

    if-eqz v0, :cond_0

    invoke-virtual {v4}, Lg1/I;->l()Ljava/util/List;

    move-result-object v4

    goto :goto_1

    :cond_0
    invoke-virtual {v4}, Lg1/I;->m()Ljava/util/List;

    move-result-object v4

    :goto_1
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public static final l(J)F
    .locals 1

    const/16 v0, 0x20

    shr-long/2addr p0, v0

    long-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    return p0
.end method

.method public static final m(Lg1/p;)V
    .locals 1

    move-object v0, p0

    check-cast v0, LH0/p;

    iget-object v0, v0, LH0/p;->I:LH0/p;

    iget-boolean v0, v0, LH0/p;->V:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lg1/f;->v(Lg1/m;I)Lg1/j0;

    move-result-object p0

    invoke-virtual {p0}, Lg1/j0;->A1()V

    :cond_0
    return-void
.end method

.method public static final n(Lg1/z;)V
    .locals 0

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p0

    invoke-virtual {p0}, Lg1/I;->D()V

    return-void
.end method

.method public static final o(Lg1/B0;)V
    .locals 0

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p0

    invoke-virtual {p0}, Lg1/I;->F()V

    return-void
.end method

.method public static final p(J)Z
    .locals 2

    const-wide/16 v0, 0x2

    and-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static final q(J)Z
    .locals 2

    const-wide/16 v0, 0x1

    and-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static final r(Lg1/I;)Z
    .locals 3

    iget-object v0, p0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->d:Lg1/E;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    const/4 v2, 0x3

    if-eq v0, v2, :cond_3

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, Lg1/I;->u()Lg1/I;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-static {p0}, Lg1/f;->r(Lg1/I;)Z

    move-result v1

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "no parent for idle node"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    new-instance p0, LD2/c;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_2
    const/4 v1, 0x0

    :cond_3
    :goto_0
    return v1
.end method

.method public static final s(Lg1/I;)Z
    .locals 1

    iget-object v0, p0, Lg1/I;->O:Lg1/I;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, v0, Lg1/I;->O:Lg1/I;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    iget-object p0, p0, Lg1/I;->n0:Lg1/M;

    iget-boolean p0, p0, Lg1/M;->b:Z

    if-eqz p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public static final t(LH0/p;LK4/a;)V
    .locals 2

    iget-object v0, p0, LH0/p;->O:Lg1/o0;

    if-nez v0, :cond_0

    new-instance v0, Lg1/o0;

    move-object v1, p0

    check-cast v1, Lg1/n0;

    invoke-direct {v0, v1}, Lg1/o0;-><init>(Lg1/n0;)V

    iput-object v0, p0, LH0/p;->O:Lg1/o0;

    :cond_0
    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object p0

    check-cast p0, Lh1/v;

    invoke-virtual {p0}, Lh1/v;->getSnapshotObserver()Lg1/u0;

    move-result-object p0

    sget-object v1, Lg1/e;->N:Lg1/e;

    invoke-virtual {p0, v0, v1, p1}, Lg1/u0;->a(Lg1/t0;LK4/c;LK4/a;)V

    return-void
.end method

.method public static final u(Lg1/m;)V
    .locals 4

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p0

    iget-boolean v0, p0, Lg1/I;->a0:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v0

    check-cast v0, Lh1/v;

    iget-object v0, v0, Lh1/v;->q0:LI0/d;

    if-eqz v0, :cond_1

    iget-object v1, v0, LI0/d;->d:Lp1/a;

    iget-object v1, v1, Lp1/a;->a:LF0/A;

    iget v2, p0, Lg1/I;->J:I

    new-instance v3, LI0/c;

    invoke-direct {v3, v0, p0}, LI0/c;-><init>(LI0/d;Lg1/I;)V

    invoke-virtual {v1, v2, v3}, LF0/A;->j(ILK4/g;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static final v(Lg1/m;I)Lg1/j0;
    .locals 2

    move-object v0, p0

    check-cast v0, LH0/p;

    iget-object v0, v0, LH0/p;->I:LH0/p;

    iget-object v0, v0, LH0/p;->P:Lg1/j0;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lg1/j0;->t1()LH0/p;

    move-result-object v1

    if-eq v1, p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lg1/k0;->g(I)Z

    move-result p0

    if-eqz p0, :cond_1

    iget-object v0, v0, Lg1/j0;->X:Lg1/j0;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-object v0
.end method

.method public static final w(LH0/p;)LO0/z;
    .locals 0

    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object p0

    check-cast p0, Lh1/v;

    invoke-virtual {p0}, Lh1/v;->getGraphicsContext()LO0/z;

    move-result-object p0

    return-object p0
.end method

.method public static final x(Lg1/m;)Lg1/j0;
    .locals 1

    move-object v0, p0

    check-cast v0, LH0/p;

    iget-object v0, v0, LH0/p;->I:LH0/p;

    iget-boolean v0, v0, LH0/p;->V:Z

    if-nez v0, :cond_0

    const-string v0, "Cannot get LayoutCoordinates, Modifier.Node is not attached."

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x2

    invoke-static {p0, v0}, Lg1/f;->v(Lg1/m;I)Lg1/j0;

    move-result-object p0

    invoke-virtual {p0}, Lg1/j0;->t1()LH0/p;

    move-result-object v0

    iget-boolean v0, v0, LH0/p;->V:Z

    if-nez v0, :cond_1

    const-string v0, "LayoutCoordinates is not attached."

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_1
    return-object p0
.end method

.method public static final y(Lg1/m;)Lg1/I;
    .locals 0

    check-cast p0, LH0/p;

    iget-object p0, p0, LH0/p;->I:LH0/p;

    iget-object p0, p0, LH0/p;->P:Lg1/j0;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lg1/j0;->W:Lg1/I;

    return-object p0

    :cond_0
    const-string p0, "Cannot obtain node coordinator. Is the Modifier.Node attached?"

    invoke-static {p0}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object p0

    throw p0
.end method

.method public static final z(Lg1/m;)Lg1/s0;
    .locals 0

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p0

    iget-object p0, p0, Lg1/I;->U:Lh1/v;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "This node does not have an owner."

    invoke-static {p0}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object p0

    throw p0
.end method
