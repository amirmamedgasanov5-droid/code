.class public final synthetic Lo0/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lo0/h;


# direct methods
.method public synthetic constructor <init>(Lo0/h;I)V
    .locals 0

    iput p2, p0, Lo0/f;->I:I

    iput-object p1, p0, Lo0/f;->J:Lo0/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 4

    iget v0, p0, Lo0/f;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lo0/f;->J:Lo0/h;

    iget-object v1, v0, Lo0/h;->a0:Lf0/T;

    iget-object v2, v0, Lo0/h;->g0:LM0/r;

    iget-boolean v0, v0, Lo0/h;->b0:Z

    invoke-virtual {v1}, Lf0/T;->b()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-static {v2}, LM0/r;->b(LM0/r;)V

    goto :goto_0

    :cond_0
    if-nez v0, :cond_1

    iget-object v0, v1, Lf0/T;->c:Lh1/J0;

    if-eqz v0, :cond_1

    check-cast v0, Lh1/o0;

    invoke-virtual {v0}, Lh1/o0;->b()V

    :cond_1
    :goto_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v0

    :pswitch_0
    iget-object v0, p0, Lo0/f;->J:Lo0/h;

    iget-object v1, v0, Lo0/h;->a0:Lf0/T;

    iget-object v1, v1, Lf0/T;->w:Lf0/q;

    iget-object v0, v0, Lo0/h;->f0:Lw1/k;

    iget v0, v0, Lw1/k;->e:I

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v1, Lf0/q;->J:Lf0/T;

    iget-object v1, v1, Lf0/T;->r:Lf0/P;

    invoke-virtual {v1, v0}, Lf0/P;->b(I)Z

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v0

    :pswitch_1
    iget-object v0, p0, Lo0/f;->J:Lo0/h;

    iget-object v0, v0, Lo0/h;->e0:Lq0/Z;

    invoke-virtual {v0}, Lq0/Z;->p()V

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v0

    :pswitch_2
    iget-object v0, p0, Lo0/f;->J:Lo0/h;

    invoke-static {v0}, Lg1/f;->u(Lg1/m;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_3
    iget-object v0, p0, Lo0/f;->J:Lo0/h;

    iget-object v0, v0, Lo0/h;->e0:Lq0/Z;

    invoke-virtual {v0}, Lq0/Z;->f()V

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v0

    :pswitch_4
    iget-object v0, p0, Lo0/f;->J:Lo0/h;

    iget-object v0, v0, Lo0/h;->e0:Lq0/Z;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lq0/Z;->d(Z)LU4/o0;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v0

    :pswitch_5
    iget-object v0, p0, Lo0/f;->J:Lo0/h;

    iget-object v0, v0, Lo0/h;->e0:Lq0/Z;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lq0/Z;->h(Z)V

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v0

    :pswitch_6
    iget-object v0, p0, Lo0/f;->J:Lo0/h;

    invoke-static {v0}, Lg1/f;->u(Lg1/m;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
