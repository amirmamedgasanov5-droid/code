.class public final Le1/g0;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Le1/h0;


# direct methods
.method public synthetic constructor <init>(Le1/h0;I)V
    .locals 0

    iput p2, p0, Le1/g0;->I:I

    iput-object p1, p0, Le1/g0;->J:Le1/h0;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, Le1/g0;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lg1/I;

    check-cast p2, Le1/h0;

    iget-object p2, p1, Lg1/I;->o0:Le1/H;

    iget-object v0, p0, Le1/g0;->J:Le1/h0;

    if-nez p2, :cond_0

    new-instance p2, Le1/H;

    iget-object v1, v0, Le1/h0;->a:Le1/j0;

    invoke-direct {p2, p1, v1}, Le1/H;-><init>(Lg1/I;Le1/j0;)V

    iput-object p2, p1, Lg1/I;->o0:Le1/H;

    :cond_0
    iput-object p2, v0, Le1/h0;->b:Le1/H;

    invoke-virtual {v0}, Le1/h0;->a()Le1/H;

    move-result-object p1

    invoke-virtual {p1}, Le1/H;->d()V

    invoke-virtual {v0}, Le1/h0;->a()Le1/H;

    move-result-object p1

    iget-object p2, p1, Le1/H;->K:Le1/j0;

    iget-object v0, v0, Le1/h0;->a:Le1/j0;

    if-eq p2, v0, :cond_1

    iput-object v0, p1, Le1/H;->K:Le1/j0;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Le1/H;->e(Z)V

    const/4 v0, 0x7

    iget-object p1, p1, Le1/H;->I:Lg1/I;

    invoke-static {p1, p2, v0}, Lg1/I;->X(Lg1/I;ZI)V

    :cond_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, Lg1/I;

    check-cast p2, LK4/e;

    iget-object v0, p0, Le1/g0;->J:Le1/h0;

    invoke-virtual {v0}, Le1/h0;->a()Le1/H;

    move-result-object v0

    new-instance v1, Le1/E;

    iget-object v2, v0, Le1/H;->X:Ljava/lang/String;

    invoke-direct {v1, v0, p2, v2}, Le1/E;-><init>(Le1/H;LK4/e;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lg1/I;->e0(Le1/L;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_1
    check-cast p1, Lg1/I;

    check-cast p2, Lv0/u;

    iget-object p1, p0, Le1/g0;->J:Le1/h0;

    invoke-virtual {p1}, Le1/h0;->a()Le1/H;

    move-result-object p1

    iput-object p2, p1, Le1/H;->J:Lv0/u;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
