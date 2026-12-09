.class public final LQ/D;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LR/x0;

.field public final synthetic J:LR/z;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:LD0/g;


# direct methods
.method public constructor <init>(LR/x0;LR/z;Ljava/lang/Object;LD0/g;)V
    .locals 0

    iput-object p1, p0, LQ/D;->I:LR/x0;

    iput-object p2, p0, LQ/D;->J:LR/z;

    iput-object p3, p0, LQ/D;->K:Ljava/lang/Object;

    iput-object p4, p0, LQ/D;->L:LD0/g;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    check-cast p1, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    and-int/lit8 v0, p2, 0x3

    const/4 v7, 0x0

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v1, 0x2

    const/4 v9, 0x1

    if-eq v0, v1, :cond_0

    move v0, v9

    goto :goto_0

    :cond_0
    move v0, v7

    :goto_0
    and-int/2addr p2, v9

    invoke-virtual {p1, p2, v0}, Lv0/r;->R(IZ)Z

    move-result p2

    if-eqz p2, :cond_10

    new-instance p2, LQ/e;

    iget-object v0, p0, LQ/D;->J:LR/z;

    const/4 v1, 0x1

    invoke-direct {p2, v1, v0}, LQ/e;-><init>(ILjava/lang/Object;)V

    sget-object v4, LR/d;->j:LR/E0;

    iget-object v0, p0, LQ/D;->I:LR/x0;

    invoke-virtual {v0}, LR/x0;->g()Z

    move-result v1

    sget-object v10, Lv0/n;->a:Lv0/U;

    iget-object v2, v0, LR/x0;->a:LG0/a;

    if-nez v1, :cond_4

    const v1, 0x63564970

    invoke-virtual {p1, v1}, Lv0/r;->Z(I)V

    invoke-virtual {p1, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v1, :cond_1

    if-ne v3, v10, :cond_3

    :cond_1
    invoke-static {}, Li4/b;->q()LF0/h;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, LF0/h;->e()LK4/c;

    move-result-object v3

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    invoke-static {v1}, Li4/b;->r(LF0/h;)LF0/h;

    move-result-object v5

    :try_start_0
    invoke-virtual {v2}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v1, v5, v3}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    invoke-virtual {p1, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v3, v2

    :cond_3
    invoke-virtual {p1, v7}, Lv0/r;->p(Z)V

    goto :goto_2

    :catchall_0
    move-exception p1

    invoke-static {v1, v5, v3}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    throw p1

    :cond_4
    const v1, 0x635a29cd

    invoke-virtual {p1, v1}, Lv0/r;->Z(I)V

    invoke-virtual {p1, v7}, Lv0/r;->p(Z)V

    invoke-virtual {v2}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v3

    :goto_2
    const v1, 0x522f0047

    invoke-virtual {p1, v1}, Lv0/r;->Z(I)V

    iget-object v11, p0, LQ/D;->K:Ljava/lang/Object;

    invoke-static {v3, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz v2, :cond_5

    move v2, v5

    goto :goto_3

    :cond_5
    move v2, v3

    :goto_3
    invoke-virtual {p1, v7}, Lv0/r;->p(Z)V

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {p1, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    if-nez v6, :cond_6

    if-ne v12, v10, :cond_7

    :cond_6
    new-instance v6, LQ/C;

    const/4 v12, 0x0

    invoke-direct {v6, v12, v0}, LQ/C;-><init>(ILjava/lang/Object;)V

    invoke-static {v6}, Lv0/b;->m(LK4/a;)Lv0/E;

    move-result-object v12

    invoke-virtual {p1, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v12, Lv0/T0;

    invoke-interface {v12}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {p1, v1}, Lv0/r;->Z(I)V

    invoke-static {v6, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    move v3, v5

    :cond_8
    invoke-virtual {p1, v7}, Lv0/r;->p(Z)V

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {p1, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v1, :cond_9

    if-ne v5, v10, :cond_a

    :cond_9
    new-instance v1, LQ/C;

    const/4 v5, 0x1

    invoke-direct {v1, v5, v0}, LQ/C;-><init>(ILjava/lang/Object;)V

    invoke-static {v1}, Lv0/b;->m(LK4/a;)Lv0/E;

    move-result-object v5

    invoke-virtual {p1, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    check-cast v5, Lv0/T0;

    invoke-interface {v5}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p2, v1, p1, v8}, LQ/e;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LR/z;

    const/4 v6, 0x0

    move-object v1, v2

    move-object v2, v3

    move-object v3, p2

    move-object v5, p1

    invoke-static/range {v0 .. v6}, LR/C0;->c(LR/x0;Ljava/lang/Comparable;Ljava/lang/Comparable;LR/z;LR/E0;Lv0/r;I)LR/u0;

    move-result-object p2

    sget-object v0, LH0/n;->a:LH0/n;

    invoke-virtual {p1, p2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_b

    if-ne v2, v10, :cond_c

    :cond_b
    new-instance v2, LG1/e;

    const/16 v1, 0xa

    invoke-direct {v2, v1, p2}, LG1/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    check-cast v2, LK4/c;

    invoke-static {v0, v2}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object p2

    sget-object v0, LH0/c;->I:LH0/h;

    invoke-static {v0, v7}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v0

    iget-wide v1, p1, Lv0/r;->T:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    invoke-virtual {p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v2

    invoke-static {p2, p1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object p2

    sget-object v3, Lg1/k;->f:Lg1/j;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lg1/j;->b:Lg1/i;

    invoke-virtual {p1}, Lv0/r;->d0()V

    iget-boolean v4, p1, Lv0/r;->S:Z

    if-eqz v4, :cond_d

    invoke-virtual {p1, v3}, Lv0/r;->k(LK4/a;)V

    goto :goto_4

    :cond_d
    invoke-virtual {p1}, Lv0/r;->n0()V

    :goto_4
    sget-object v3, Lg1/j;->f:Lg1/h;

    invoke-static {v3, v0, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Lg1/j;->e:Lg1/h;

    invoke-static {v0, v2, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Lg1/j;->g:Lg1/h;

    iget-boolean v2, p1, Lv0/r;->S:Z

    if-nez v2, :cond_e

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f

    :cond_e
    invoke-static {v1, p1, v1, v0}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_f
    sget-object v0, Lg1/j;->d:Lg1/h;

    invoke-static {v0, p2, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-object p2, p0, LQ/D;->L:LD0/g;

    invoke-virtual {p2, v11, p1, v8}, LD0/g;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1, v9}, Lv0/r;->p(Z)V

    goto :goto_5

    :cond_10
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_5
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
