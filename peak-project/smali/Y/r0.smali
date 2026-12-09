.class public final LY/r0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, LY/r0;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    const/4 v0, 0x0

    sget-object v1, Lv0/n;->a:Lv0/U;

    const v2, 0x15733969

    iget v3, p0, LY/r0;->I:I

    packed-switch v3, :pswitch_data_0

    check-cast p1, LH0/q;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    invoke-virtual {p2, v2}, Lv0/r;->Z(I)V

    sget-object p1, LY/q0;->u:Ljava/util/WeakHashMap;

    invoke-static {p2}, LY/b;->e(Lv0/r;)LY/q0;

    move-result-object p1

    invoke-virtual {p2, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result p3

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez p3, :cond_0

    if-ne v2, v1, :cond_1

    :cond_0
    new-instance v2, LY/Q;

    iget-object p1, p1, LY/q0;->f:LY/a;

    invoke-direct {v2, p1}, LY/Q;-><init>(LY/a;)V

    invoke-virtual {p2, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    check-cast v2, LY/Q;

    invoke-virtual {p2, v0}, Lv0/r;->p(Z)V

    return-object v2

    :pswitch_0
    check-cast p1, LH0/q;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    invoke-virtual {p2, v2}, Lv0/r;->Z(I)V

    sget-object p1, LY/q0;->u:Ljava/util/WeakHashMap;

    invoke-static {p2}, LY/b;->e(Lv0/r;)LY/q0;

    move-result-object p1

    invoke-virtual {p2, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result p3

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez p3, :cond_2

    if-ne v2, v1, :cond_3

    :cond_2
    new-instance v2, LY/Q;

    iget-object p1, p1, LY/q0;->e:LY/a;

    invoke-direct {v2, p1}, LY/Q;-><init>(LY/a;)V

    invoke-virtual {p2, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    check-cast v2, LY/Q;

    invoke-virtual {p2, v0}, Lv0/r;->p(Z)V

    return-object v2

    :pswitch_1
    check-cast p1, LH0/q;

    check-cast p2, Lv0/r;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    invoke-virtual {p2, v2}, Lv0/r;->Z(I)V

    sget-object p1, LY/q0;->u:Ljava/util/WeakHashMap;

    invoke-static {p2}, LY/b;->e(Lv0/r;)LY/q0;

    move-result-object p1

    invoke-virtual {p2, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result p3

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez p3, :cond_4

    if-ne v2, v1, :cond_5

    :cond_4
    new-instance v2, LY/Q;

    iget-object p1, p1, LY/q0;->c:LY/a;

    invoke-direct {v2, p1}, LY/Q;-><init>(LY/a;)V

    invoke-virtual {p2, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v2, LY/Q;

    invoke-virtual {p2, v0}, Lv0/r;->p(Z)V

    return-object v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
