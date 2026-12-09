.class public final Lg1/g0;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lg1/j0;


# direct methods
.method public synthetic constructor <init>(Lg1/j0;I)V
    .locals 0

    iput p2, p0, Lg1/g0;->I:I

    iput-object p1, p0, Lg1/g0;->J:Lg1/j0;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lg1/g0;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lg1/g0;->J:Lg1/j0;

    iget-object v0, v0, Lg1/j0;->Y:Lg1/j0;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lg1/j0;->A1()V

    :cond_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    iget-object v0, p0, Lg1/g0;->J:Lg1/j0;

    iget-object v1, v0, Lg1/j0;->m0:LO0/s;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v2, v0, Lg1/j0;->l0:LR0/c;

    invoke-virtual {v0, v1, v2}, Lg1/j0;->n1(LO0/s;LR0/c;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
