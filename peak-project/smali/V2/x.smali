.class public final LV2/x;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/g;


# instance fields
.field public final synthetic I:Ljava/util/ArrayList;

.field public final synthetic J:F


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;F)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV2/x;->I:Ljava/util/ArrayList;

    iput p2, p0, LV2/x;->J:F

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

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x4

    goto :goto_0

    :cond_0
    const/4 p1, 0x2

    :goto_0
    or-int/2addr p1, p4

    goto :goto_1

    :cond_1
    move p1, p4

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
    or-int/2addr p1, p4

    :cond_3
    and-int/lit16 p4, p1, 0x93

    const/4 v7, 0x1

    const/16 v0, 0x92

    const/4 v8, 0x0

    if-eq p4, v0, :cond_4

    move p4, v7

    goto :goto_3

    :cond_4
    move p4, v8

    :goto_3
    and-int/2addr p1, v7

    invoke-virtual {p3, p1, p4}, Lv0/r;->R(IZ)Z

    move-result p1

    if-eqz p1, :cond_a

    iget-object p1, p0, LV2/x;->I:Ljava/util/ArrayList;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    const p4, -0x2d2afa6c

    invoke-virtual {p3, p4}, Lv0/r;->Z(I)V

    sget-object p4, LH0/n;->a:LH0/n;

    const/16 v0, 0x13

    int-to-float v1, v0

    const/16 v0, 0x8

    int-to-float v6, v0

    const/4 v3, 0x0

    const/4 v5, 0x6

    const/4 v2, 0x0

    move-object v0, p4

    move v4, v6

    invoke-static/range {v0 .. v5}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v0

    invoke-static {v6}, LY/i;->g(F)LY/g;

    move-result-object v1

    sget-object v2, LH0/c;->R:LH0/g;

    const/4 v3, 0x6

    invoke-static {v1, v2, p3, v3}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v1

    iget-wide v2, p3, Lv0/r;->T:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual {p3}, Lv0/r;->l()Lv0/l0;

    move-result-object v3

    invoke-static {v0, p3}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    sget-object v4, Lg1/k;->f:Lg1/j;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lg1/j;->b:Lg1/i;

    invoke-virtual {p3}, Lv0/r;->d0()V

    iget-boolean v5, p3, Lv0/r;->S:Z

    if-eqz v5, :cond_5

    invoke-virtual {p3, v4}, Lv0/r;->k(LK4/a;)V

    goto :goto_4

    :cond_5
    invoke-virtual {p3}, Lv0/r;->n0()V

    :goto_4
    sget-object v4, Lg1/j;->f:Lg1/h;

    invoke-static {v4, v1, p3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->e:Lg1/h;

    invoke-static {v1, v3, p3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->g:Lg1/h;

    iget-boolean v3, p3, Lv0/r;->S:Z

    if-nez v3, :cond_6

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    :cond_6
    invoke-static {v2, p3, v2, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_7
    sget-object v1, Lg1/j;->d:Lg1/h;

    invoke-static {v1, v0, p3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const v0, -0x3d7ca73c

    invoke-virtual {p3, v0}, Lv0/r;->Z(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v0, v8

    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v9, v0, 0x1

    if-ltz v0, :cond_8

    move-object v10, v1

    check-cast v10, LV2/l;

    iget v1, p0, LV2/x;->J:F

    invoke-static {p4, v1}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v1

    const/4 v2, 0x5

    invoke-static {p2, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    mul-int/lit8 v2, v2, 0x3

    add-int/2addr v2, v0

    const-wide/16 v3, 0x1c

    const/16 v5, 0x180

    const/4 v6, 0x0

    move-object v0, v1

    move v1, v2

    move-wide v2, v3

    move-object v4, p3

    invoke-static/range {v0 .. v6}, LO3/T2;->a(LH0/q;IJLv0/r;II)LH0/q;

    move-result-object v0

    invoke-static {v10, v0, p3, v8}, LV2/y;->a(LV2/l;LH0/q;Lv0/r;I)V

    move v0, v9

    goto :goto_5

    :cond_8
    invoke-static {}, LP3/v5;->j()V

    const/4 p1, 0x0

    throw p1

    :cond_9
    invoke-virtual {p3, v8}, Lv0/r;->p(Z)V

    invoke-virtual {p3, v7}, Lv0/r;->p(Z)V

    invoke-virtual {p3, v8}, Lv0/r;->p(Z)V

    goto :goto_6

    :cond_a
    invoke-virtual {p3}, Lv0/r;->U()V

    :goto_6
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
