.class public final synthetic LT/h0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LT/j0;


# direct methods
.method public synthetic constructor <init>(LT/j0;I)V
    .locals 0

    iput p2, p0, LT/h0;->I:I

    iput-object p1, p0, LT/h0;->J:LT/j0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 3

    iget v0, p0, LT/h0;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LT/h0;->J:LT/j0;

    iget-object v0, v0, LT/j0;->j0:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le1/v;

    if-eqz v0, :cond_0

    const-wide/16 v1, 0x0

    invoke-interface {v0, v1, v2}, Le1/v;->j0(J)J

    move-result-wide v0

    goto :goto_0

    :cond_0
    const-wide v0, 0x7fc000007fc00000L    # 2.247117487993712E307

    :goto_0
    new-instance v2, LN0/b;

    invoke-direct {v2, v0, v1}, LN0/b;-><init>(J)V

    return-object v2

    :pswitch_0
    iget-object v0, p0, LT/h0;->J:LT/j0;

    iget-wide v0, v0, LT/j0;->l0:J

    new-instance v2, LN0/b;

    invoke-direct {v2, v0, v1}, LN0/b;-><init>(J)V

    return-object v2

    :pswitch_1
    iget-object v0, p0, LT/h0;->J:LT/j0;

    invoke-virtual {v0}, LT/j0;->m1()V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
