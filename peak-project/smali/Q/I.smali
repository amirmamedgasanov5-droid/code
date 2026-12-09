.class public final LQ/I;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Z

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Z)V
    .locals 0

    iput p1, p0, LQ/I;->I:I

    iput-boolean p3, p0, LQ/I;->J:Z

    iput-object p2, p0, LQ/I;->K:Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    const/4 v0, 0x1

    iget-object v1, p0, LQ/I;->K:Ljava/lang/Object;

    sget-object v2, Lx4/n;->a:Lx4/n;

    iget-boolean v3, p0, LQ/I;->J:Z

    iget v4, p0, LQ/I;->I:I

    packed-switch v4, :pswitch_data_0

    check-cast p1, Lo1/j;

    if-nez v3, :cond_0

    sget-object v3, Lo1/v;->a:[LQ4/h;

    sget-object v3, Lo1/t;->i:Lo1/w;

    invoke-virtual {p1, v3, v2}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    :cond_0
    new-instance v3, Ls0/Q;

    check-cast v1, Ls0/Y;

    invoke-direct {v3, v1, v0}, Ls0/Q;-><init>(Ls0/Y;I)V

    sget-object v0, Lo1/v;->a:[LQ4/h;

    sget-object v0, Lo1/i;->h:Lo1/w;

    new-instance v1, Lo1/a;

    const/4 v4, 0x0

    invoke-direct {v1, v4, v3}, Lo1/a;-><init>(Ljava/lang/String;Lx4/c;)V

    invoke-virtual {p1, v0, v1}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    return-object v2

    :pswitch_0
    check-cast p1, LO0/B;

    if-nez v3, :cond_1

    check-cast v1, LK4/a;

    invoke-interface {v1}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1, v0}, LO0/B;->w(Z)V

    return-object v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
