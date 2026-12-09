.class public final LV2/w0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public J:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>()V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, LV2/w0;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 2
    iput p1, p0, LV2/w0;->I:I

    iput-object p2, p0, LV2/w0;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, LV2/w0;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LO0/G;

    iget-object p1, p1, LO0/G;->a:[F

    iget-object v0, p0, LV2/w0;->J:Ljava/lang/Object;

    check-cast v0, Le1/v;

    invoke-interface {v0}, Le1/v;->T()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Le1/d0;->i(Le1/v;)Le1/v;

    move-result-object v1

    invoke-interface {v1, v0, p1}, Le1/v;->d0(Le1/v;[F)V

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, Le1/v;

    iget-object v0, p0, LV2/w0;->J:Ljava/lang/Object;

    check-cast v0, Lf0/T;

    invoke-virtual {v0}, Lf0/T;->d()Lf0/v0;

    move-result-object v0

    if-eqz v0, :cond_1

    iput-object p1, v0, Lf0/v0;->c:Le1/v;

    :cond_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iget-object v0, p0, LV2/w0;->J:Ljava/lang/Object;

    check-cast v0, La1/x;

    if-eqz v0, :cond_2

    iput-boolean p1, v0, La1/x;->c:Z

    :cond_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_2
    check-cast p1, Lm4/d;

    iget-object v0, p0, LV2/w0;->J:Ljava/lang/Object;

    check-cast v0, LU4/g;

    invoke-virtual {v0}, LU4/g;->u()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0, p1}, LU4/g;->y(Ljava/lang/Object;)V

    :cond_3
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
