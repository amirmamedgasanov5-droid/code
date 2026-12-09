.class public final synthetic Lr4/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lr4/f;


# direct methods
.method public synthetic constructor <init>(Lr4/f;I)V
    .locals 0

    iput p2, p0, Lr4/c;->I:I

    iput-object p1, p0, Lr4/c;->J:Lr4/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    iget v0, p0, Lr4/c;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LQ0/d;

    const-string v0, "$this$onDrawBackdrop"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lr4/c;->J:Lr4/f;

    iget-object v1, v0, Lr4/f;->W:Lr4/a;

    iget-object v2, v0, Lr4/f;->i0:Lv0/g0;

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Le1/v;

    iget-object v3, v0, Lr4/f;->Z:LK4/c;

    iget-object v0, v0, Lr4/f;->f0:Lr4/e;

    invoke-interface {v1, p1, v0, v2, v3}, Lr4/a;->a(LQ0/d;LD1/c;Le1/v;LK4/c;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, LQ0/d;

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lr4/c;->J:Lr4/f;

    iget-object v6, v0, Lr4/f;->g0:LR0/c;

    if-eqz v6, :cond_2

    iget-object v1, v0, Lr4/f;->j0:Lv0/c0;

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v7

    invoke-interface {p1}, LQ0/d;->a()J

    move-result-wide v1

    const/16 v8, 0x20

    shr-long/2addr v1, v8

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    float-to-int v1, v1

    float-to-int v9, v7

    mul-int/lit8 v2, v9, 0x2

    add-int/2addr v1, v2

    invoke-interface {p1}, LQ0/d;->a()J

    move-result-wide v3

    const-wide v10, 0xffffffffL

    and-long/2addr v3, v10

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    float-to-int v3, v3

    add-int/2addr v3, v2

    int-to-long v1, v1

    shl-long/2addr v1, v8

    int-to-long v3, v3

    and-long/2addr v3, v10

    or-long/2addr v3, v1

    iget-object v5, v0, Lr4/f;->k0:Lr4/c;

    move-object v1, p1

    move-object v2, v6

    invoke-static/range {v0 .. v5}, LP3/u0;->a(Lg1/m;LQ0/d;LR0/c;JLK4/c;)V

    const/4 v0, 0x0

    cmpg-float v0, v7, v0

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_0
    neg-int v0, v9

    int-to-long v0, v0

    shl-long v2, v0, v8

    and-long/2addr v0, v10

    or-long/2addr v0, v2

    :goto_0
    iget-wide v2, v6, LR0/c;->t:J

    invoke-static {v2, v3, v0, v1}, LD1/j;->b(JJ)Z

    move-result v2

    if-nez v2, :cond_1

    iput-wide v0, v6, LR0/c;->t:J

    iget-wide v2, v6, LR0/c;->u:J

    shr-long v4, v0, v8

    long-to-int v4, v4

    and-long/2addr v0, v10

    long-to-int v0, v0

    iget-object v1, v6, LR0/c;->a:LR0/e;

    invoke-interface {v1, v4, v0, v2, v3}, LR0/e;->A(IIJ)V

    :cond_1
    invoke-static {p1, v6}, LO3/D3;->a(LQ0/d;LR0/c;)V

    :cond_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    check-cast p1, LQ0/d;

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, LQ0/d;->B0()LB/d;

    move-result-object v0

    invoke-virtual {v0}, LB/d;->j()LO0/s;

    move-result-object v0

    iget-object v1, p0, Lr4/c;->J:Lr4/f;

    iget-object v2, v1, Lr4/f;->j0:Lv0/c0;

    invoke-virtual {v2}, Lv0/c0;->h()F

    move-result v2

    const/4 v3, 0x0

    cmpg-float v3, v2, v3

    if-nez v3, :cond_3

    goto :goto_1

    :cond_3
    invoke-interface {v0, v2, v2}, LO0/s;->q(FF)V

    :goto_1
    iget-object v4, v1, Lr4/f;->c0:LK4/e;

    new-instance v5, Lr4/c;

    const/4 v6, 0x4

    invoke-direct {v5, v1, v6}, Lr4/c;-><init>(Lr4/f;I)V

    invoke-interface {v4, p1, v5}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez v3, :cond_4

    goto :goto_2

    :cond_4
    neg-float p1, v2

    invoke-interface {v0, p1, p1}, LO0/s;->q(FF)V

    :goto_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_2
    check-cast p1, LO0/B;

    const-string v0, "<this>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-interface {p1, v0}, LO0/B;->w(Z)V

    iget-object v1, p0, Lr4/c;->J:Lr4/f;

    iget-object v1, v1, Lr4/f;->X:Lr4/j;

    iget-object v1, v1, Lr4/j;->g:Lr4/i;

    invoke-interface {p1, v1}, LO0/B;->R0(LO0/P;)V

    invoke-interface {p1, v0}, LO0/B;->h0(I)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_3
    check-cast p1, LQ0/d;

    const-string v0, "$this$recordLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lr4/c;->J:Lr4/f;

    iget-object v1, v0, Lr4/f;->b0:LK4/c;

    if-eqz v1, :cond_5

    invoke-interface {v1, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    iget-object v1, v0, Lr4/f;->l0:Lr4/c;

    invoke-virtual {v1, p1}, Lr4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v0, Lr4/f;->d0:LK4/c;

    if-eqz v1, :cond_6

    invoke-interface {v1, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    iget-object v0, v0, Lr4/f;->e0:LK4/c;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
