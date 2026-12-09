.class public final LV/U;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic M:I


# direct methods
.method public synthetic constructor <init>(ILB4/d;I)V
    .locals 0

    iput p3, p0, LV/U;->M:I

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, LV/U;->M:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LV/y0;

    check-cast p2, LN0/b;

    iget-wide p1, p2, LN0/b;->a:J

    check-cast p3, LB4/d;

    new-instance p1, LV/U;

    const/4 p2, 0x3

    const/4 v0, 0x2

    invoke-direct {p1, p2, p3, v0}, LV/U;-><init>(ILB4/d;I)V

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/U;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2

    :pswitch_0
    check-cast p1, LU4/w;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    check-cast p3, LB4/d;

    new-instance p1, LV/U;

    const/4 p2, 0x3

    const/4 v0, 0x1

    invoke-direct {p1, p2, p3, v0}, LV/U;-><init>(ILB4/d;I)V

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/U;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2

    :pswitch_1
    check-cast p1, LU4/w;

    check-cast p2, LN0/b;

    iget-wide p1, p2, LN0/b;->a:J

    check-cast p3, LB4/d;

    new-instance p1, LV/U;

    const/4 p2, 0x3

    const/4 v0, 0x0

    invoke-direct {p1, p2, p3, v0}, LV/U;-><init>(ILB4/d;I)V

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/U;->h(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    sget-object v0, Lx4/n;->a:Lx4/n;

    iget v1, p0, LV/U;->M:I

    packed-switch v1, :pswitch_data_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    return-object v0

    :pswitch_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    return-object v0

    :pswitch_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
