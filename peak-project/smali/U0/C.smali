.class public final LU0/C;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LU0/D;


# direct methods
.method public synthetic constructor <init>(LU0/D;I)V
    .locals 0

    iput p2, p0, LU0/C;->I:I

    iput-object p1, p0, LU0/C;->J:LU0/D;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    iget v0, p0, LU0/C;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, LQ0/d;

    iget-object v0, p0, LU0/C;->J:LU0/D;

    iget-object v1, v0, LU0/D;->b:LU0/c;

    iget v2, v0, LU0/D;->k:F

    iget v0, v0, LU0/D;->l:F

    invoke-interface {p1}, LQ0/d;->B0()LB/d;

    move-result-object v3

    invoke-virtual {v3}, LB/d;->s()J

    move-result-wide v4

    invoke-virtual {v3}, LB/d;->j()LO0/s;

    move-result-object v6

    invoke-interface {v6}, LO0/s;->g()V

    :try_start_0
    iget-object v6, v3, LB/d;->J:Ljava/lang/Object;

    check-cast v6, LC/f;

    const-wide/16 v7, 0x0

    invoke-virtual {v6, v2, v0, v7, v8}, LC/f;->u(FFJ)V

    invoke-virtual {v1, p1}, LU0/c;->a(LQ0/d;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v3, v4, v5}, LA/f;->v(LB/d;J)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :catchall_0
    move-exception p1

    invoke-static {v3, v4, v5}, LA/f;->v(LB/d;J)V

    throw p1

    :pswitch_0
    check-cast p1, LU0/B;

    const/4 p1, 0x1

    iget-object v0, p0, LU0/C;->J:LU0/D;

    iput-boolean p1, v0, LU0/D;->d:Z

    iget-object p1, v0, LU0/D;->f:Lkotlin/jvm/internal/l;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
