.class public final LQ/o;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LQ/p;

.field public final synthetic K:J


# direct methods
.method public synthetic constructor <init>(LQ/p;JI)V
    .locals 0

    iput p4, p0, LQ/o;->I:I

    iput-object p1, p0, LQ/o;->J:LQ/p;

    iput-wide p2, p0, LQ/o;->K:J

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    iget v0, p0, LQ/o;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LQ/o;->J:LQ/p;

    iget-object v1, v0, LQ/p;->Y:LQ/q;

    invoke-virtual {v1}, LQ/q;->a()Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-wide v1, v0, LQ/p;->Z:J

    sget-wide v3, Landroidx/compose/animation/a;->a:J

    invoke-static {v1, v2, v3, v4}, LD1/l;->a(JJ)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-wide v0, p0, LQ/o;->K:J

    goto :goto_0

    :cond_0
    iget-wide v0, v0, LQ/p;->Z:J

    goto :goto_0

    :cond_1
    iget-object v0, v0, LQ/p;->Y:LQ/q;

    iget-object v0, v0, LQ/q;->d:LO/L;

    invoke-virtual {v0, p1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lv0/T0;

    if-eqz p1, :cond_2

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LD1/l;

    iget-wide v0, p1, LD1/l;->a:J

    goto :goto_0

    :cond_2
    const-wide/16 v0, 0x0

    :goto_0
    new-instance p1, LD1/l;

    invoke-direct {p1, v0, v1}, LD1/l;-><init>(J)V

    return-object p1

    :pswitch_0
    check-cast p1, LR/s0;

    invoke-interface {p1}, LR/s0;->a()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, LQ/o;->J:LQ/p;

    iget-object v2, v1, LQ/p;->Y:LQ/q;

    invoke-virtual {v2}, LQ/q;->a()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const-wide/16 v2, 0x0

    if-eqz v0, :cond_4

    iget-wide v4, v1, LQ/p;->Z:J

    sget-wide v6, Landroidx/compose/animation/a;->a:J

    invoke-static {v4, v5, v6, v7}, LD1/l;->a(JJ)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-wide v4, p0, LQ/o;->K:J

    goto :goto_1

    :cond_3
    iget-wide v4, v1, LQ/p;->Z:J

    goto :goto_1

    :cond_4
    iget-object v0, v1, LQ/p;->Y:LQ/q;

    iget-object v0, v0, LQ/q;->d:LO/L;

    invoke-interface {p1}, LR/s0;->a()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv0/T0;

    if-eqz v0, :cond_5

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LD1/l;

    iget-wide v4, v0, LD1/l;->a:J

    goto :goto_1

    :cond_5
    move-wide v4, v2

    :goto_1
    iget-object v0, v1, LQ/p;->Y:LQ/q;

    iget-object v0, v0, LQ/q;->d:LO/L;

    invoke-interface {p1}, LR/s0;->b()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lv0/T0;

    if-eqz p1, :cond_6

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LD1/l;

    iget-wide v2, p1, LD1/l;->a:J

    :cond_6
    iget-object p1, v1, LQ/p;->X:Lv0/Y;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LQ/Z;

    if-eqz p1, :cond_7

    new-instance v0, LD1/l;

    invoke-direct {v0, v4, v5}, LD1/l;-><init>(J)V

    new-instance v1, LD1/l;

    invoke-direct {v1, v2, v3}, LD1/l;-><init>(J)V

    iget-object p1, p1, LQ/Z;->b:LK4/e;

    invoke-interface {p1, v0, v1}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LR/z;

    if-nez p1, :cond_8

    :cond_7
    const/high16 p1, 0x43c80000    # 400.0f

    const/4 v0, 0x5

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v1, p1, v2, v0}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object p1

    :cond_8
    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
