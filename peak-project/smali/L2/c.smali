.class public final synthetic LL2/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LD0/g;


# direct methods
.method public synthetic constructor <init>(LD0/g;I)V
    .locals 0

    iput p2, p0, LL2/c;->I:I

    iput-object p1, p0, LL2/c;->J:LD0/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    iget v0, p0, LL2/c;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LQ/x;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Integer;

    const-string p3, "$this$AnimatedVisibility"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p1, LH0/n;->a:LH0/n;

    sget-object p3, LY/i;->c:LY/d;

    sget-object v0, LH0/c;->U:LH0/f;

    const/4 v1, 0x0

    invoke-static {p3, v0, p2, v1}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object p3

    iget-wide v2, p2, Lv0/r;->T:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    invoke-virtual {p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v2

    invoke-static {p1, p2}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object p1

    sget-object v3, Lg1/k;->f:Lg1/j;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lg1/j;->b:Lg1/i;

    invoke-virtual {p2}, Lv0/r;->d0()V

    iget-boolean v4, p2, Lv0/r;->S:Z

    if-eqz v4, :cond_0

    invoke-virtual {p2, v3}, Lv0/r;->k(LK4/a;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lv0/r;->n0()V

    :goto_0
    sget-object v3, Lg1/j;->f:Lg1/h;

    invoke-static {v3, p3, p2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object p3, Lg1/j;->e:Lg1/h;

    invoke-static {p3, v2, p2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object p3, Lg1/j;->g:Lg1/h;

    iget-boolean v2, p2, Lv0/r;->S:Z

    if-nez v2, :cond_1

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    :cond_1
    invoke-static {v0, p2, v0, p3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_2
    sget-object p3, Lg1/j;->d:Lg1/h;

    invoke-static {p3, p1, p2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p3, p0, LL2/c;->J:LD0/g;

    invoke-virtual {p3, p2, p1}, LD0/g;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-virtual {p2, p1}, Lv0/r;->p(Z)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, LY/q;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    const-string v0, "$this$BoxWithConstraints"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v0, p3, 0x6

    const/4 v1, 0x2

    if-nez v0, :cond_4

    invoke-virtual {p2, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x4

    goto :goto_1

    :cond_3
    move v0, v1

    :goto_1
    or-int/2addr p3, v0

    :cond_4
    and-int/lit8 v0, p3, 0x13

    const/16 v2, 0x12

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v0, v2, :cond_5

    move v0, v4

    goto :goto_2

    :cond_5
    move v0, v3

    :goto_2
    and-int/2addr p3, v4

    invoke-virtual {p2, p3, v0}, Lv0/r;->R(IZ)Z

    move-result p3

    if-eqz p3, :cond_6

    new-instance p3, LL2/f;

    invoke-interface {p1}, LY/q;->a()F

    move-result v0

    sget v2, LL2/e;->a:F

    sub-float/2addr v0, v2

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-direct {p3, p1, v0}, LL2/f;-><init>(LY/q;F)V

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v0, p0, LL2/c;->J:LD0/g;

    invoke-virtual {v0, p3, p2, p1}, LD0/g;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_6
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
