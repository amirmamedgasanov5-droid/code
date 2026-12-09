.class public final synthetic LX2/R0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/g;


# instance fields
.field public final synthetic I:LR/c;

.field public final synthetic J:J

.field public final synthetic K:J

.field public final synthetic L:Lv0/Y;


# direct methods
.method public synthetic constructor <init>(LR/c;JJLv0/Y;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LX2/R0;->I:LR/c;

    iput-wide p2, p0, LX2/R0;->J:J

    iput-wide p4, p0, LX2/R0;->K:J

    iput-object p6, p0, LX2/R0;->L:Lv0/Y;

    return-void
.end method


# virtual methods
.method public final c(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    check-cast p1, LQ/l;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    check-cast p3, Lv0/r;

    check-cast p4, Ljava/lang/Integer;

    const-string p4, "$this$AnimatedContent"

    invoke-static {p1, p4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    if-nez p2, :cond_5

    const p2, -0x32d04f27

    invoke-virtual {p3, p2}, Lv0/r;->Z(I)V

    sget-object p2, LH0/n;->a:LH0/n;

    sget-object p4, LY/i;->a:LY/b;

    sget-object v0, LH0/c;->R:LH0/g;

    invoke-static {p4, v0, p3, p1}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object p4

    iget-wide v0, p3, Lv0/r;->T:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    invoke-virtual {p3}, Lv0/r;->l()Lv0/l0;

    move-result-object v1

    invoke-static {p2, p3}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object p2

    sget-object v2, Lg1/k;->f:Lg1/j;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lg1/j;->b:Lg1/i;

    invoke-virtual {p3}, Lv0/r;->d0()V

    iget-boolean v3, p3, Lv0/r;->S:Z

    if-eqz v3, :cond_0

    invoke-virtual {p3, v2}, Lv0/r;->k(LK4/a;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Lv0/r;->n0()V

    :goto_0
    sget-object v2, Lg1/j;->f:Lg1/h;

    invoke-static {v2, p4, p3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object p4, Lg1/j;->e:Lg1/h;

    invoke-static {p4, v1, p3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object p4, Lg1/j;->g:Lg1/h;

    iget-boolean v1, p3, Lv0/r;->S:Z

    if-nez v1, :cond_1

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    invoke-static {v0, p3, v0, p4}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_2
    sget-object p4, Lg1/j;->d:Lg1/h;

    invoke-static {p4, p2, p3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-wide v0, p0, LX2/R0;->J:J

    const-wide/16 v2, 0x0

    cmp-long p2, v0, v2

    iget-object p4, p0, LX2/R0;->L:Lv0/Y;

    if-lez p2, :cond_3

    invoke-interface {p4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    sub-long/2addr v4, v0

    goto :goto_1

    :cond_3
    move-wide v4, v2

    :goto_1
    invoke-static {v4, v5}, LX2/r1;->k(J)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    const/16 v1, 0x30

    invoke-static {p2, v0, p3, v1}, LX2/r1;->e(Ljava/lang/String;ZLv0/r;I)V

    iget-wide v4, p0, LX2/R0;->K:J

    cmp-long p2, v4, v2

    if-lez p2, :cond_4

    invoke-interface {p4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    sub-long/2addr v2, v4

    :cond_4
    invoke-static {v2, v3}, LX2/r1;->k(J)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, p1, p3, v1}, LX2/r1;->e(Ljava/lang/String;ZLv0/r;I)V

    invoke-virtual {p3, v0}, Lv0/r;->p(Z)V

    invoke-virtual {p3, p1}, Lv0/r;->p(Z)V

    goto :goto_2

    :cond_5
    const p2, -0x32cc6748    # -1.8832064E8f

    invoke-virtual {p3, p2}, Lv0/r;->Z(I)V

    iget-object p2, p0, LX2/R0;->I:LR/c;

    invoke-virtual {p3, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result p4

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-nez p4, :cond_6

    sget-object p4, Lv0/n;->a:Lv0/U;

    if-ne v0, p4, :cond_7

    :cond_6
    new-instance v0, LM2/s;

    const/16 p4, 0x8

    invoke-direct {v0, p2, p4}, LM2/s;-><init>(LR/c;I)V

    invoke-virtual {p3, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v0, LK4/a;

    invoke-static {v0, p3, p1}, LX2/r1;->b(LK4/a;Lv0/r;I)V

    invoke-virtual {p3, p1}, Lv0/r;->p(Z)V

    :goto_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
