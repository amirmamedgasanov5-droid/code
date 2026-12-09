.class public final synthetic LM2/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LK4/a;


# direct methods
.method public synthetic constructor <init>(LK4/a;I)V
    .locals 0

    iput p2, p0, LM2/a;->I:I

    iput-object p1, p0, LM2/a;->J:LK4/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    iget v0, p0, LM2/a;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LD1/c;

    iget-object p1, p0, LM2/a;->J:LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LN0/b;

    return-object p1

    :pswitch_0
    check-cast p1, LN0/b;

    iget-object p1, p0, LM2/a;->J:LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    check-cast p1, Lg1/K;

    const-string v0, "$this$drawWithContent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p1, Lg1/K;->I:LQ0/b;

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v0

    const/16 v2, 0x20

    shr-long/2addr v0, v2

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    iget-object v1, p0, LM2/a;->J:LK4/a;

    invoke-interface {v1}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    mul-float v5, v1, v0

    invoke-virtual {p1}, Lg1/K;->a()J

    move-result-wide v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    invoke-virtual {p1}, Lg1/K;->B0()LB/d;

    move-result-object v0

    invoke-virtual {v0}, LB/d;->s()J

    move-result-wide v8

    invoke-virtual {v0}, LB/d;->j()LO0/s;

    move-result-object v1

    invoke-interface {v1}, LO0/s;->g()V

    :try_start_0
    iget-object v1, v0, LB/d;->J:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, LC/f;

    const/4 v7, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual/range {v2 .. v7}, LC/f;->l(FFFFI)V

    invoke-virtual {p1}, Lg1/K;->c()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v0, v8, v9}, LA/f;->v(LB/d;J)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :catchall_0
    move-exception p1

    invoke-static {v0, v8, v9}, LA/f;->v(LB/d;J)V

    throw p1

    :pswitch_2
    check-cast p1, LN0/b;

    iget-object p1, p0, LM2/a;->J:LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_3
    check-cast p1, LN0/b;

    iget-object p1, p0, LM2/a;->J:LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_4
    check-cast p1, Lf0/P;

    const-string v0, "$this$KeyboardActions"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, LM2/a;->J:LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_5
    check-cast p1, LO0/B;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LM2/a;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-interface {p1, v0}, LO0/B;->d(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_6
    check-cast p1, Lo1/j;

    const-string v0, "$this$semantics"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lo1/v;->c(Lo1/j;I)V

    new-instance v0, LM2/f;

    iget-object v1, p0, LM2/a;->J:LK4/a;

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, LM2/f;-><init>(LK4/a;I)V

    const-string v1, "add exercise"

    invoke-static {p1, v1, v0}, Lo1/v;->b(Lo1/j;Ljava/lang/String;LK4/a;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_7
    check-cast p1, LO0/B;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LM2/a;->J:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-interface {p1, v0}, LO0/B;->d(F)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
