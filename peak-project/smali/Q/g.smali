.class public final LQ/g;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LR/x0;

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:LK4/c;

.field public final synthetic L:LQ/q;

.field public final synthetic M:LF0/v;

.field public final synthetic N:LD0/g;


# direct methods
.method public constructor <init>(LR/x0;Ljava/lang/Object;LK4/c;LQ/q;LF0/v;LD0/g;)V
    .locals 0

    iput-object p1, p0, LQ/g;->I:LR/x0;

    iput-object p2, p0, LQ/g;->J:Ljava/lang/Object;

    iput-object p3, p0, LQ/g;->K:LK4/c;

    iput-object p4, p0, LQ/g;->L:LQ/q;

    iput-object p5, p0, LQ/g;->M:LF0/v;

    iput-object p6, p0, LQ/g;->N:LD0/g;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    move-object v7, p1

    check-cast v7, Lv0/r;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p1

    and-int/lit8 p2, p1, 0x3

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p2, v0, :cond_0

    move p2, v1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    and-int/2addr p1, v1

    invoke-virtual {v7, p1, p2}, Lv0/r;->R(IZ)Z

    move-result p1

    if-eqz p1, :cond_c

    invoke-virtual {v7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lv0/n;->a:Lv0/U;

    iget-object v0, p0, LQ/g;->K:LK4/c;

    iget-object v1, p0, LQ/g;->L:LQ/q;

    if-ne p1, p2, :cond_1

    invoke-interface {v0, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LQ/B;

    invoke-virtual {v7, p1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    check-cast p1, LQ/B;

    iget-object v2, p0, LQ/g;->I:LR/x0;

    invoke-virtual {v2}, LR/x0;->f()LR/s0;

    move-result-object v3

    invoke-interface {v3}, LR/s0;->b()Ljava/lang/Object;

    move-result-object v3

    iget-object v4, p0, LQ/g;->J:Ljava/lang/Object;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v7, v3}, Lv0/r;->g(Z)Z

    move-result v3

    invoke-virtual {v7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v3, :cond_2

    if-ne v5, p2, :cond_4

    :cond_2
    invoke-virtual {v2}, LR/x0;->f()LR/s0;

    move-result-object v3

    invoke-interface {v3}, LR/s0;->b()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    sget-object v0, LQ/Q;->b:LQ/Q;

    :goto_1
    move-object v5, v0

    goto :goto_2

    :cond_3
    invoke-interface {v0, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LQ/B;

    iget-object v0, v0, LQ/B;->b:LQ/Q;

    goto :goto_1

    :goto_2
    invoke-virtual {v7, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    check-cast v5, LQ/Q;

    invoke-virtual {v7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    iget-object v2, v2, LR/x0;->d:Lv0/g0;

    if-ne v0, p2, :cond_5

    new-instance v0, LQ/m;

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    invoke-direct {v0, v3}, LQ/m;-><init>(Z)V

    invoke-virtual {v7, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v0, LQ/m;

    iget-object v3, p1, LQ/B;->a:LQ/P;

    sget-object v6, LH0/n;->a:LH0/n;

    invoke-virtual {v7, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    invoke-virtual {v7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v8, :cond_6

    if-ne v9, p2, :cond_7

    :cond_6
    new-instance v9, LQ/e;

    const/4 v8, 0x0

    invoke-direct {v9, v8, p1}, LQ/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v7, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v9, LK4/f;

    invoke-static {v6, v9}, Landroidx/compose/ui/layout/a;->a(LH0/q;LK4/f;)LH0/q;

    move-result-object p1

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    iget-object v6, v0, LQ/m;->a:Lv0/g0;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v6, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-interface {p1, v0}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v2

    invoke-virtual {v7, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {v7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-nez p1, :cond_8

    if-ne v0, p2, :cond_9

    :cond_8
    new-instance v0, LG1/e;

    const/4 p1, 0x7

    invoke-direct {v0, p1, v4}, LG1/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v7, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    move-object p1, v0

    check-cast p1, LK4/c;

    invoke-virtual {v7, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {v7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v0, :cond_a

    if-ne v6, p2, :cond_b

    :cond_a
    new-instance v6, LH0/m;

    const/4 p2, 0x3

    invoke-direct {v6, p2, v5}, LH0/m;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v7, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    move-object p2, v6

    check-cast p2, LK4/e;

    new-instance v0, LQ/f;

    iget-object v6, p0, LQ/g;->M:LF0/v;

    iget-object v8, p0, LQ/g;->N:LD0/g;

    invoke-direct {v0, v6, v4, v1, v8}, LQ/f;-><init>(LF0/v;Ljava/lang/Object;LQ/q;LD0/g;)V

    const v1, -0x88b4ab7

    invoke-static {v1, v0, v7}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v6

    iget-object v0, p0, LQ/g;->I:LR/x0;

    const/high16 v8, 0xc00000

    move-object v1, p1

    move-object v4, v5

    move-object v5, p2

    invoke-static/range {v0 .. v8}, Landroidx/compose/animation/b;->a(LR/x0;LK4/c;LH0/q;LQ/P;LQ/Q;LK4/e;LD0/g;Lv0/r;I)V

    goto :goto_3

    :cond_c
    invoke-virtual {v7}, Lv0/r;->U()V

    :goto_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
