.class public final Lf0/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:J

.field public final synthetic J:LH0/q;


# direct methods
.method public constructor <init>(JLH0/q;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lf0/c;->I:J

    iput-object p3, p0, Lf0/c;->J:LH0/q;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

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

    if-eqz p2, :cond_5

    const-wide v0, 0x7fc000007fc00000L    # 2.247117487993712E307

    iget-wide v4, p0, Lf0/c;->I:J

    cmp-long p2, v4, v0

    if-eqz p2, :cond_4

    const p2, -0x4a262578

    invoke-virtual {p1, p2}, Lv0/r;->Z(I)V

    invoke-static {v4, v5}, LD1/h;->b(J)F

    move-result v7

    invoke-static {v4, v5}, LD1/h;->a(J)F

    move-result v8

    iget-object v6, p0, Lf0/c;->J:LH0/q;

    const/16 v11, 0xc

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v6 .. v11}, Landroidx/compose/foundation/layout/c;->j(LH0/q;FFFFI)LH0/q;

    move-result-object p2

    sget-object v0, LH0/c;->J:LH0/h;

    invoke-static {v0, v3}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v0

    iget-wide v4, p1, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    invoke-virtual {p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {p2, p1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object p2

    sget-object v5, Lg1/k;->f:Lg1/j;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lg1/j;->b:Lg1/i;

    invoke-virtual {p1}, Lv0/r;->d0()V

    iget-boolean v6, p1, Lv0/r;->S:Z

    if-eqz v6, :cond_1

    invoke-virtual {p1, v5}, Lv0/r;->k(LK4/a;)V

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lv0/r;->n0()V

    :goto_1
    sget-object v5, Lg1/j;->f:Lg1/h;

    invoke-static {v5, v0, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Lg1/j;->e:Lg1/h;

    invoke-static {v0, v4, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Lg1/j;->g:Lg1/h;

    iget-boolean v4, p1, Lv0/r;->S:Z

    if-nez v4, :cond_2

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    :cond_2
    invoke-static {v1, p1, v1, v0}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_3
    sget-object v0, Lg1/j;->d:Lg1/h;

    invoke-static {v0, p2, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/4 p2, 0x0

    invoke-static {p2, p1, v3, v2}, Lf0/e;->b(LH0/q;Lv0/r;II)V

    invoke-virtual {p1, v2}, Lv0/r;->p(Z)V

    invoke-virtual {p1, v3}, Lv0/r;->p(Z)V

    goto :goto_2

    :cond_4
    const p2, -0x4a2083ba

    invoke-virtual {p1, p2}, Lv0/r;->Z(I)V

    iget-object p2, p0, Lf0/c;->J:LH0/q;

    invoke-static {p2, p1, v3, v3}, Lf0/e;->b(LH0/q;Lv0/r;II)V

    invoke-virtual {p1, v3}, Lv0/r;->p(Z)V

    goto :goto_2

    :cond_5
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
