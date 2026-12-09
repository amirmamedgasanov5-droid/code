.class public final synthetic LX2/N0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LY2/i;

.field public final synthetic K:Lv0/Y;


# direct methods
.method public synthetic constructor <init>(LY2/i;Lv0/Y;I)V
    .locals 0

    iput p3, p0, LX2/N0;->I:I

    iput-object p1, p0, LX2/N0;->J:LY2/i;

    iput-object p2, p0, LX2/N0;->K:Lv0/Y;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 4

    iget v0, p0, LX2/N0;->I:I

    packed-switch v0, :pswitch_data_0

    const/4 v0, 0x0

    iget-object v1, p0, LX2/N0;->K:Lv0/Y;

    invoke-static {v1, v0}, LX2/r1;->j(Lv0/Y;Z)V

    iget-object v0, p0, LX2/N0;->J:LY2/i;

    sget-object v1, Ly4/s;->I:Ly4/s;

    invoke-virtual {v0, v1}, LY2/i;->h(Ljava/util/List;)V

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, LY2/i;->g(J)V

    iget-object v3, v0, LY2/i;->d:Lv0/e0;

    invoke-virtual {v3, v1, v2}, Lv0/e0;->i(J)V

    invoke-virtual {v0, v1, v2}, LY2/i;->i(J)V

    iget-object v1, v0, LY2/i;->f:Lv0/g0;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v0}, LY2/i;->e()V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    const/4 v0, 0x0

    iget-object v1, p0, LX2/N0;->K:Lv0/Y;

    invoke-static {v1, v0}, LX2/r1;->j(Lv0/Y;Z)V

    iget-object v0, p0, LX2/N0;->J:LY2/i;

    invoke-virtual {v0}, LY2/i;->b()LY2/g;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-wide v1, v1, LY2/g;->a:J

    invoke-virtual {v0, v1, v2}, LY2/i;->f(J)V

    :cond_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
