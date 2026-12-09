.class public abstract LY/l;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LO/L;

.field public static final b:LO/L;

.field public static final c:LY/k;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x1

    invoke-static {v0}, LY/l;->c(Z)LO/L;

    move-result-object v0

    sput-object v0, LY/l;->a:LO/L;

    const/4 v0, 0x0

    invoke-static {v0}, LY/l;->c(Z)LO/L;

    move-result-object v0

    sput-object v0, LY/l;->b:LO/L;

    sget-object v0, LY/k;->b:LY/k;

    sput-object v0, LY/l;->c:LY/k;

    return-void
.end method

.method public static final a(LH0/q;Lv0/r;I)V
    .locals 6

    const v0, -0xc96ce69

    invoke-virtual {p1, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p2, 0x6

    const/4 v1, 0x2

    if-nez v0, :cond_1

    invoke-virtual {p1, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    or-int/2addr v0, p2

    goto :goto_1

    :cond_1
    move v0, p2

    :goto_1
    and-int/lit8 v2, v0, 0x3

    const/4 v3, 0x1

    if-eq v2, v1, :cond_2

    move v1, v3

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    and-int/2addr v0, v3

    invoke-virtual {p1, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-wide v0, p1, Lv0/r;->T:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    invoke-static {p0, p1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    invoke-virtual {p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v2

    sget-object v4, Lg1/k;->f:Lg1/j;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lg1/j;->b:Lg1/i;

    invoke-virtual {p1}, Lv0/r;->d0()V

    iget-boolean v5, p1, Lv0/r;->S:Z

    if-eqz v5, :cond_3

    invoke-virtual {p1, v4}, Lv0/r;->k(LK4/a;)V

    goto :goto_3

    :cond_3
    invoke-virtual {p1}, Lv0/r;->n0()V

    :goto_3
    sget-object v4, Lg1/j;->f:Lg1/h;

    sget-object v5, LY/l;->c:LY/k;

    invoke-static {v4, v5, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->e:Lg1/h;

    invoke-static {v4, v2, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->d:Lg1/h;

    invoke-static {v2, v1, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->g:Lg1/h;

    iget-boolean v2, p1, Lv0/r;->S:Z

    if-nez v2, :cond_4

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    :cond_4
    invoke-static {v0, p1, v0, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_5
    invoke-virtual {p1, v3}, Lv0/r;->p(Z)V

    goto :goto_4

    :cond_6
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_4
    invoke-virtual {p1}, Lv0/r;->t()Lv0/p0;

    move-result-object p1

    if-eqz p1, :cond_7

    new-instance v0, LT2/C;

    const/4 v1, 0x2

    invoke-direct {v0, p0, p2, v1}, LT2/C;-><init>(LH0/q;II)V

    iput-object v0, p1, Lv0/p0;->d:LK4/e;

    :cond_7
    return-void
.end method

.method public static final b(Le1/W;Le1/X;Le1/K;LD1/m;IILH0/d;)V
    .locals 7

    invoke-interface {p2}, Le1/K;->U()Ljava/lang/Object;

    move-result-object p2

    instance-of v0, p2, LY/j;

    if-eqz v0, :cond_0

    check-cast p2, LY/j;

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    if-eqz p2, :cond_2

    iget-object p2, p2, LY/j;->W:LH0/h;

    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, p2

    goto :goto_2

    :cond_2
    :goto_1
    move-object v0, p6

    :goto_2
    iget p2, p1, Le1/X;->I:I

    iget p6, p1, Le1/X;->J:I

    int-to-long v1, p2

    const/16 p2, 0x20

    shl-long/2addr v1, p2

    int-to-long v3, p6

    const-wide v5, 0xffffffffL

    and-long/2addr v3, v5

    or-long/2addr v1, v3

    int-to-long v3, p4

    shl-long/2addr v3, p2

    int-to-long p4, p5

    and-long/2addr p4, v5

    or-long/2addr v3, p4

    move-object v5, p3

    invoke-interface/range {v0 .. v5}, LH0/d;->a(JJLD1/m;)J

    move-result-wide p2

    invoke-static {p0, p1, p2, p3}, Le1/W;->C(Le1/W;Le1/X;J)V

    return-void
.end method

.method public static final c(Z)LO/L;
    .locals 3

    new-instance v0, LO/L;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, LO/L;-><init>(I)V

    sget-object v1, LH0/c;->I:LH0/h;

    new-instance v2, LY/n;

    invoke-direct {v2, v1, p0}, LY/n;-><init>(LH0/d;Z)V

    invoke-virtual {v0, v1, v2}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, LH0/c;->J:LH0/h;

    new-instance v2, LY/n;

    invoke-direct {v2, v1, p0}, LY/n;-><init>(LH0/d;Z)V

    invoke-virtual {v0, v1, v2}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, LH0/c;->K:LH0/h;

    new-instance v2, LY/n;

    invoke-direct {v2, v1, p0}, LY/n;-><init>(LH0/d;Z)V

    invoke-virtual {v0, v1, v2}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, LH0/c;->L:LH0/h;

    new-instance v2, LY/n;

    invoke-direct {v2, v1, p0}, LY/n;-><init>(LH0/d;Z)V

    invoke-virtual {v0, v1, v2}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, LH0/c;->M:LH0/h;

    new-instance v2, LY/n;

    invoke-direct {v2, v1, p0}, LY/n;-><init>(LH0/d;Z)V

    invoke-virtual {v0, v1, v2}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, LH0/c;->N:LH0/h;

    new-instance v2, LY/n;

    invoke-direct {v2, v1, p0}, LY/n;-><init>(LH0/d;Z)V

    invoke-virtual {v0, v1, v2}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, LH0/c;->O:LH0/h;

    new-instance v2, LY/n;

    invoke-direct {v2, v1, p0}, LY/n;-><init>(LH0/d;Z)V

    invoke-virtual {v0, v1, v2}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, LH0/c;->P:LH0/h;

    new-instance v2, LY/n;

    invoke-direct {v2, v1, p0}, LY/n;-><init>(LH0/d;Z)V

    invoke-virtual {v0, v1, v2}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, LH0/c;->Q:LH0/h;

    new-instance v2, LY/n;

    invoke-direct {v2, v1, p0}, LY/n;-><init>(LH0/d;Z)V

    invoke-virtual {v0, v1, v2}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method public static final d(LH0/d;Z)Le1/L;
    .locals 1

    if-eqz p1, :cond_0

    sget-object v0, LY/l;->a:LO/L;

    goto :goto_0

    :cond_0
    sget-object v0, LY/l;->b:LO/L;

    :goto_0
    invoke-virtual {v0, p0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le1/L;

    if-nez v0, :cond_1

    new-instance v0, LY/n;

    invoke-direct {v0, p0, p1}, LY/n;-><init>(LH0/d;Z)V

    :cond_1
    return-object v0
.end method
