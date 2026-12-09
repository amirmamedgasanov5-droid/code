.class public final synthetic Lq0/c0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lq0/Z;


# direct methods
.method public synthetic constructor <init>(Lq0/Z;I)V
    .locals 0

    iput p2, p0, Lq0/c0;->I:I

    iput-object p1, p0, Lq0/c0;->J:Lq0/Z;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 6

    iget v0, p0, Lq0/c0;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lq0/c0;->J:Lq0/Z;

    iget-object v0, v0, Lq0/Z;->f:LK4/a;

    if-eqz v0, :cond_0

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    iget-object v0, p0, Lq0/c0;->J:Lq0/Z;

    invoke-virtual {v0}, Lq0/Z;->n()Lw1/u;

    move-result-object v1

    iget-object v1, v1, Lw1/u;->a:Lr1/g;

    invoke-virtual {v0}, Lq0/Z;->n()Lw1/u;

    move-result-object v2

    iget-object v2, v2, Lw1/u;->a:Lr1/g;

    iget-object v2, v2, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v3, v2}, Lr1/D;->b(II)J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Lq0/Z;->e(Lr1/g;J)Lw1/u;

    move-result-object v1

    iget-object v2, v0, Lq0/Z;->c:LK4/c;

    invoke-interface {v2, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lr1/M;

    iget-wide v3, v1, Lw1/u;->b:J

    invoke-direct {v2, v3, v4}, Lr1/M;-><init>(J)V

    iput-object v2, v0, Lq0/Z;->v:Lr1/M;

    iget-object v1, v0, Lq0/Z;->t:Lw1/u;

    const/4 v2, 0x5

    const/4 v5, 0x0

    invoke-static {v1, v5, v3, v4, v2}, Lw1/u;->a(Lw1/u;Lr1/g;JI)Lw1/u;

    move-result-object v1

    iput-object v1, v0, Lq0/Z;->t:Lw1/u;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lq0/Z;->h(Z)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1
    iget-object v0, p0, Lq0/c0;->J:Lq0/Z;

    iget-boolean v0, v0, Lq0/Z;->A:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
