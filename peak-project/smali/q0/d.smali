.class public final Lq0/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:J

.field public final synthetic J:Z

.field public final synthetic K:LH0/q;

.field public final synthetic L:Lq0/j;


# direct methods
.method public constructor <init>(JZLH0/q;Lq0/j;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lq0/d;->I:J

    iput-boolean p3, p0, Lq0/d;->J:Z

    iput-object p4, p0, Lq0/d;->K:LH0/q;

    iput-object p5, p0, Lq0/d;->L:Lq0/j;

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

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    and-int/2addr p2, v2

    invoke-virtual {p1, p2, v0}, Lv0/r;->R(IZ)Z

    move-result p2

    if-eqz p2, :cond_a

    const-wide v0, 0x7fc000007fc00000L    # 2.247117487993712E307

    iget-wide v4, p0, Lq0/d;->I:J

    cmp-long p2, v4, v0

    sget-object v0, Lv0/n;->a:Lv0/U;

    iget-object v1, p0, Lq0/d;->L:Lq0/j;

    iget-boolean v6, p0, Lq0/d;->J:Z

    if-eqz p2, :cond_7

    const p2, 0x34c4c6

    invoke-virtual {p1, p2}, Lv0/r;->Z(I)V

    if-eqz v6, :cond_1

    sget-object p2, LY/c;->b:LY/b;

    goto :goto_1

    :cond_1
    sget-object p2, LY/c;->a:LY/b;

    :goto_1
    invoke-static {v4, v5}, LD1/h;->b(J)F

    move-result v8

    invoke-static {v4, v5}, LD1/h;->a(J)F

    move-result v9

    iget-object v7, p0, Lq0/d;->K:LH0/q;

    const/16 v12, 0xc

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v7 .. v12}, Landroidx/compose/foundation/layout/c;->j(LH0/q;FFFFI)LH0/q;

    move-result-object v4

    sget-object v5, LH0/c;->R:LH0/g;

    invoke-static {p2, v5, p1, v3}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object p2

    iget-wide v7, p1, Lv0/r;->T:J

    invoke-static {v7, v8}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    invoke-virtual {p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v4, p1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    sget-object v8, Lg1/k;->f:Lg1/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lg1/j;->b:Lg1/i;

    invoke-virtual {p1}, Lv0/r;->d0()V

    iget-boolean v9, p1, Lv0/r;->S:Z

    if-eqz v9, :cond_2

    invoke-virtual {p1, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_2

    :cond_2
    invoke-virtual {p1}, Lv0/r;->n0()V

    :goto_2
    sget-object v8, Lg1/j;->f:Lg1/h;

    invoke-static {v8, p2, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object p2, Lg1/j;->e:Lg1/h;

    invoke-static {p2, v7, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object p2, Lg1/j;->g:Lg1/h;

    iget-boolean v7, p1, Lv0/r;->S:Z

    if-nez v7, :cond_3

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    :cond_3
    invoke-static {v5, p1, v5, p2}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_4
    sget-object p2, Lg1/j;->d:Lg1/h;

    invoke-static {p2, v4, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object p2, LH0/n;->a:LH0/n;

    invoke-virtual {p1, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_5

    if-ne v5, v0, :cond_6

    :cond_5
    new-instance v5, Lq0/c;

    const/4 v0, 0x0

    invoke-direct {v5, v1, v0}, Lq0/c;-><init>(Lq0/j;I)V

    invoke-virtual {p1, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast v5, LK4/a;

    const/4 v0, 0x6

    invoke-static {v0, p2, v5, p1, v6}, LP3/j0;->c(ILH0/q;LK4/a;Lv0/r;Z)V

    invoke-virtual {p1, v2}, Lv0/r;->p(Z)V

    invoke-virtual {p1, v3}, Lv0/r;->p(Z)V

    goto :goto_3

    :cond_7
    const p2, 0x42f938

    invoke-virtual {p1, p2}, Lv0/r;->Z(I)V

    invoke-virtual {p1, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result p2

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez p2, :cond_8

    if-ne v2, v0, :cond_9

    :cond_8
    new-instance v2, Lq0/c;

    const/4 p2, 0x1

    invoke-direct {v2, v1, p2}, Lq0/c;-><init>(Lq0/j;I)V

    invoke-virtual {p1, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v2, LK4/a;

    iget-object p2, p0, Lq0/d;->K:LH0/q;

    invoke-static {v3, p2, v2, p1, v6}, LP3/j0;->c(ILH0/q;LK4/a;Lv0/r;Z)V

    invoke-virtual {p1, v3}, Lv0/r;->p(Z)V

    goto :goto_3

    :cond_a
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
