.class public final synthetic LP2/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LK4/c;


# direct methods
.method public synthetic constructor <init>(ILK4/c;)V
    .locals 0

    iput p1, p0, LP2/h;->I:I

    iput-object p2, p0, LP2/h;->J:LK4/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    iget v0, p0, LP2/h;->I:I

    packed-switch v0, :pswitch_data_0

    sget-object v0, LP2/G;->J:LP2/G;

    iget-object v1, p0, LP2/h;->J:LK4/c;

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    sget-object v0, LP2/G;->I:LP2/G;

    iget-object v1, p0, LP2/h;->J:LK4/c;

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1
    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, LP2/h;->J:LK4/c;

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_2
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, LP2/h;->J:LK4/c;

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_3
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, LP2/h;->J:LK4/c;

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
