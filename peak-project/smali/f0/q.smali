.class public final synthetic Lf0/q;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lf0/T;


# direct methods
.method public synthetic constructor <init>(Lf0/T;I)V
    .locals 0

    iput p2, p0, Lf0/q;->I:I

    iput-object p1, p0, Lf0/q;->J:Lf0/T;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    iget v0, p0, Lf0/q;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lw1/j;

    iget-object v0, p0, Lf0/q;->J:Lf0/T;

    iget-object v0, v0, Lf0/T;->r:Lf0/P;

    iget p1, p1, Lw1/j;->a:I

    invoke-virtual {v0, p1}, Lf0/P;->b(I)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_0
    check-cast p1, Lw1/j;

    iget-object v0, p0, Lf0/q;->J:Lf0/T;

    iget-object v0, v0, Lf0/T;->r:Lf0/P;

    iget p1, p1, Lw1/j;->a:I

    invoke-virtual {v0, p1}, Lf0/P;->b(I)Z

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    check-cast p1, Lw1/u;

    iget-object v0, p1, Lw1/u;->a:Lr1/g;

    iget-object v0, v0, Lr1/g;->J:Ljava/lang/String;

    iget-object v1, p0, Lf0/q;->J:Lf0/T;

    iget-object v2, v1, Lf0/T;->j:Lr1/g;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    iget-object v2, v2, Lr1/g;->J:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v2, v3

    :goto_0
    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lf0/G;->I:Lf0/G;

    iget-object v2, v1, Lf0/T;->k:Lv0/g0;

    invoke-virtual {v2, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v0, v1, Lf0/T;->t:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v2, v1, Lf0/T;->s:Lv0/g0;

    invoke-virtual {v2, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_2
    :goto_1
    sget-wide v4, Lr1/M;->b:J

    invoke-virtual {v1, v4, v5}, Lf0/T;->f(J)V

    invoke-virtual {v1, v4, v5}, Lf0/T;->e(J)V

    iget-object v0, v1, Lf0/T;->u:LK4/c;

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, v1, Lf0/T;->b:Lv0/p0;

    iget-object v0, p1, Lv0/p0;->a:Lv0/x;

    if-eqz v0, :cond_3

    invoke-virtual {v0, p1, v3}, Lv0/x;->s(Lv0/p0;Ljava/lang/Object;)Lv0/O;

    :cond_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_2
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    iget-object v0, p0, Lf0/q;->J:Lf0/T;

    iget-object v0, v0, Lf0/T;->q:Lv0/g0;

    invoke-virtual {v0, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
