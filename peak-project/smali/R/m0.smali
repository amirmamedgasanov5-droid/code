.class public final synthetic LR/m0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LR/m;


# direct methods
.method public synthetic constructor <init>(LR/m;I)V
    .locals 0

    iput p2, p0, LR/m0;->I:I

    iput-object p1, p0, LR/m0;->J:LR/m;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 3

    iget v0, p0, LR/m0;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LR/m0;->J:LR/m;

    iget-object v0, v0, LR/m;->J:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LN0/b;

    iget-wide v0, v0, LN0/b;->a:J

    new-instance v2, LN0/b;

    invoke-direct {v2, v0, v1}, LN0/b;-><init>(J)V

    return-object v2

    :pswitch_0
    const/4 v0, 0x0

    iget-object v1, p0, LR/m0;->J:LR/m;

    iput-boolean v0, v1, LR/m;->N:Z

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1
    const/4 v0, 0x0

    iget-object v1, p0, LR/m0;->J:LR/m;

    iput-boolean v0, v1, LR/m;->N:Z

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
