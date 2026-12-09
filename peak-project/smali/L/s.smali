.class public final synthetic LL/s;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LU1/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, LL/s;->a:I

    iput-object p2, p0, LL/s;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .locals 3

    iget v0, p0, LL/s;->a:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, Ly/e;

    iget-object v0, p0, LL/s;->b:Ljava/lang/Object;

    check-cast v0, Ly/i;

    iget-object v1, p1, Ly/e;->a:Ly/j;

    iget-object v1, v1, Ly/j;->e:Ly/l;

    iget-boolean v1, v1, Ly/l;->g:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, LH/e;

    const/16 v2, 0x19

    invoke-direct {v1, v0, v2, p1}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object p1, v0, Ly/i;->a:Ljava/util/concurrent/Executor;

    invoke-interface {p1, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :goto_0
    return-void

    :pswitch_0
    iget-object v0, p0, LL/s;->b:Ljava/lang/Object;

    check-cast v0, LI1/i;

    check-cast p1, Lx/h;

    invoke-virtual {v0, p1}, LI1/i;->a(Ljava/lang/Object;)Z

    return-void

    :pswitch_1
    check-cast p1, Lx/h;

    const-string p1, "SurfaceViewImpl"

    const-string v0, "Safe to release surface."

    invoke-static {p1, v0}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, LL/s;->b:Ljava/lang/Object;

    check-cast p1, LL/c;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, LL/c;->d()V

    :cond_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
