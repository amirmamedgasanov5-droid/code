.class public final synthetic Lf0/U;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lf0/d0;


# direct methods
.method public synthetic constructor <init>(Lf0/d0;I)V
    .locals 0

    iput p2, p0, Lf0/U;->I:I

    iput-object p1, p0, Lf0/U;->J:Lf0/d0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lf0/U;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, La1/r;

    const/4 v0, 0x0

    invoke-static {p1, v0}, La1/q;->h(La1/r;Z)J

    move-result-wide v0

    iget-object v2, p0, Lf0/U;->J:Lf0/d0;

    invoke-interface {v2, v0, v1}, Lf0/d0;->d(J)V

    invoke-virtual {p1}, La1/r;->a()V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, LN0/b;

    iget-wide v0, p1, LN0/b;->a:J

    iget-object p1, p0, Lf0/U;->J:Lf0/d0;

    invoke-interface {p1, v0, v1}, Lf0/d0;->c(J)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
