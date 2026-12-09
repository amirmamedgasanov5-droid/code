.class public final Lc/j;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic M:I

.field public final synthetic N:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;LB4/d;I)V
    .locals 0

    iput p3, p0, Lc/j;->M:I

    iput-object p1, p0, Lc/j;->N:Ljava/lang/Object;

    const/4 p1, 0x3

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lc/j;->M:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LU4/w;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    check-cast p3, LB4/d;

    new-instance p1, Lc/j;

    iget-object p2, p0, Lc/j;->N:Ljava/lang/Object;

    check-cast p2, Ls0/Y;

    const/4 v0, 0x1

    invoke-direct {p1, p2, p3, v0}, Lc/j;-><init>(Ljava/lang/Object;LB4/d;I)V

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lc/j;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2

    :pswitch_0
    check-cast p1, LX4/f;

    check-cast p2, Ljava/lang/Throwable;

    check-cast p3, LB4/d;

    new-instance p1, Lc/j;

    iget-object p2, p0, Lc/j;->N:Ljava/lang/Object;

    check-cast p2, Lkotlin/jvm/internal/q;

    const/4 v0, 0x0

    invoke-direct {p1, p2, p3, v0}, Lc/j;-><init>(Ljava/lang/Object;LB4/d;I)V

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lc/j;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    sget-object v0, Lx4/n;->a:Lx4/n;

    iget-object v1, p0, Lc/j;->N:Ljava/lang/Object;

    iget v2, p0, Lc/j;->M:I

    packed-switch v2, :pswitch_data_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    check-cast v1, Ls0/Y;

    iget-object p1, v1, Ls0/Y;->l:LH1/G;

    invoke-virtual {p1}, LH1/G;->invoke()Ljava/lang/Object;

    return-object v0

    :pswitch_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    check-cast v1, Lkotlin/jvm/internal/q;

    const/4 p1, 0x1

    iput-boolean p1, v1, Lkotlin/jvm/internal/q;->I:Z

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
