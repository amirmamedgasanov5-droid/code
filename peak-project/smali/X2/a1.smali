.class public final LX2/a1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/g;


# instance fields
.field public final synthetic I:Ljava/util/List;

.field public final synthetic J:LY2/g;

.field public final synthetic K:Ljava/util/ArrayList;

.field public final synthetic L:LY2/i;

.field public final synthetic M:LL2/j;

.field public final synthetic N:LX2/U;


# direct methods
.method public constructor <init>(Ljava/util/List;LY2/g;Ljava/util/ArrayList;LY2/i;LL2/j;LX2/U;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX2/a1;->I:Ljava/util/List;

    iput-object p2, p0, LX2/a1;->J:LY2/g;

    iput-object p3, p0, LX2/a1;->K:Ljava/util/ArrayList;

    iput-object p4, p0, LX2/a1;->L:LY2/i;

    iput-object p5, p0, LX2/a1;->M:LL2/j;

    iput-object p6, p0, LX2/a1;->N:LX2/U;

    return-void
.end method


# virtual methods
.method public final c(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    check-cast p1, La0/c;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    check-cast p3, Lv0/r;

    check-cast p4, Ljava/lang/Number;

    invoke-virtual {p4}, Ljava/lang/Number;->intValue()I

    move-result p4

    and-int/lit8 v0, p4, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p3, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p4

    goto :goto_1

    :cond_1
    move v0, p4

    :goto_1
    and-int/lit8 p4, p4, 0x30

    if-nez p4, :cond_3

    invoke-virtual {p3, p2}, Lv0/r;->d(I)Z

    move-result p4

    if-eqz p4, :cond_2

    const/16 p4, 0x20

    goto :goto_2

    :cond_2
    const/16 p4, 0x10

    :goto_2
    or-int/2addr v0, p4

    :cond_3
    and-int/lit16 p4, v0, 0x93

    const/4 v1, 0x1

    const/16 v2, 0x92

    const/4 v10, 0x0

    if-eq p4, v2, :cond_4

    move p4, v1

    goto :goto_3

    :cond_4
    move p4, v10

    :goto_3
    and-int/2addr v0, v1

    invoke-virtual {p3, v0, p4}, Lv0/r;->R(IZ)Z

    move-result p4

    if-eqz p4, :cond_10

    iget-object p4, p0, LX2/a1;->I:Ljava/util/List;

    invoke-interface {p4, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    move-object v1, p4

    check-cast v1, LY2/h;

    const p4, 0x7b865c9

    invoke-virtual {p3, p4}, Lv0/r;->Z(I)V

    iget-object p4, p0, LX2/a1;->J:LY2/g;

    iget-object v0, p4, LY2/g;->c:Ljava/util/List;

    add-int/lit8 v2, p2, 0x1

    invoke-static {v0, v2}, Ly4/l;->J(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    move v0, v10

    goto :goto_5

    :cond_5
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v10

    :cond_6
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LY2/h;

    iget-boolean v3, v3, LY2/h;->d:Z

    if-nez v3, :cond_6

    add-int/lit8 v2, v2, 0x1

    if-ltz v2, :cond_7

    goto :goto_4

    :cond_7
    invoke-static {}, LP3/v5;->i()V

    const/4 p1, 0x0

    throw p1

    :cond_8
    move v0, v2

    :goto_5
    iget-object v2, p0, LX2/a1;->K:Ljava/util/ArrayList;

    invoke-static {p2, v2}, Ly4/l;->s(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p2

    move-object v2, p2

    check-cast v2, LX2/T;

    iget-object p2, p0, LX2/a1;->L:LY2/i;

    invoke-virtual {p3, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {p3, p4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v3, v4

    invoke-virtual {p3, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v3, v4

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-nez v3, :cond_9

    if-ne v4, v5, :cond_a

    :cond_9
    new-instance v4, LX2/U0;

    const/4 v3, 0x0

    invoke-direct {v4, p2, p4, v1, v3}, LX2/U0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {p3, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    move-object v3, v4

    check-cast v3, LK4/e;

    iget-object v4, p0, LX2/a1;->M:LL2/j;

    invoke-virtual {p3, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    invoke-virtual {p3, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v6, v7

    invoke-virtual {p3, p4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v6, v7

    invoke-virtual {p3, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v6, v7

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-nez v6, :cond_b

    if-ne v7, v5, :cond_c

    :cond_b
    new-instance v7, LX2/V0;

    invoke-direct {v7, v4, p2, p4, v1}, LX2/V0;-><init>(LL2/j;LY2/i;LY2/g;LY2/h;)V

    invoke-virtual {p3, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    move-object v4, v7

    check-cast v4, LK4/a;

    invoke-virtual {p3, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    invoke-virtual {p3, p4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v6, v7

    invoke-virtual {p3, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v6, v7

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-nez v6, :cond_d

    if-ne v7, v5, :cond_e

    :cond_d
    new-instance v7, LX2/W0;

    invoke-direct {v7, p2, p4, v1}, LX2/W0;-><init>(LY2/i;LY2/g;LY2/h;)V

    invoke-virtual {p3, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_e
    move-object v5, v7

    check-cast v5, LK4/a;

    iget-object p2, p0, LX2/a1;->N:LX2/U;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p4, p4, LY2/g;->b:Ljava/lang/String;

    const-string v6, "exerciseName"

    invoke-static {p4, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p2, p2, LX2/U;->b:Ljava/util/HashMap;

    invoke-static {p4}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p4

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p4, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p4

    const-string v6, "toLowerCase(...)"

    invoke-static {p4, v6}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Float;

    if-eqz p2, :cond_f

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    :goto_6
    move v6, p2

    goto :goto_7

    :cond_f
    const/4 p2, 0x0

    goto :goto_6

    :goto_7
    sget-object p2, LH0/n;->a:LH0/n;

    invoke-static {p1, p2}, La0/c;->a(La0/c;LH0/q;)LH0/q;

    move-result-object v7

    const/4 v9, 0x0

    move-object v8, p3

    invoke-static/range {v0 .. v9}, LX2/r1;->d(ILY2/h;LX2/T;LK4/e;LK4/a;LK4/a;FLH0/q;Lv0/r;I)V

    invoke-virtual {p3, v10}, Lv0/r;->p(Z)V

    goto :goto_8

    :cond_10
    invoke-virtual {p3}, Lv0/r;->U()V

    :goto_8
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
