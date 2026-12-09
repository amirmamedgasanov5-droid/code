.class public final synthetic LR/l0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LK4/e;


# direct methods
.method public synthetic constructor <init>(ILK4/e;)V
    .locals 0

    iput p1, p0, LR/l0;->I:I

    iput-object p2, p0, LR/l0;->J:LK4/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iget v0, p0, LR/l0;->I:I

    packed-switch v0, :pswitch_data_0

    check-cast p1, La1/r;

    const/4 v0, 0x0

    invoke-static {p1, v0}, La1/q;->h(La1/r;Z)J

    move-result-wide v0

    const/16 v2, 0x20

    shr-long/2addr v0, v2

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iget-object v1, p0, LR/l0;->J:LK4/e;

    invoke-interface {v1, p1, v0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1}, La1/r;->a()V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    check-cast p1, LR/k;

    iget-object v0, p1, LR/k;->e:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, LR/d;->j:LR/E0;

    iget-object v1, v1, LR/E0;->b:LK4/c;

    iget-object p1, p1, LR/k;->f:LR/r;

    invoke-interface {v1, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iget-object v1, p0, LR/l0;->J:LK4/e;

    invoke-interface {v1, v0, p1}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
