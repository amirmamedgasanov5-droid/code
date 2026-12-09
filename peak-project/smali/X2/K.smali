.class public final synthetic LX2/K;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LX2/Q;


# direct methods
.method public synthetic constructor <init>(LX2/Q;I)V
    .locals 0

    iput p2, p0, LX2/K;->I:I

    iput-object p1, p0, LX2/K;->J:LX2/Q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, LX2/K;->I:I

    check-cast p1, LN0/b;

    packed-switch v0, :pswitch_data_0

    iget-object p1, p0, LX2/K;->J:LX2/Q;

    invoke-virtual {p1}, LX2/Q;->a()V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    iget-object p1, p0, LX2/K;->J:LX2/Q;

    invoke-virtual {p1}, LX2/Q;->a()V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
