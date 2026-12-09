.class public final synthetic Lf0/V;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Lf0/d0;


# direct methods
.method public synthetic constructor <init>(Lf0/d0;I)V
    .locals 0

    iput p2, p0, Lf0/V;->I:I

    iput-object p1, p0, Lf0/V;->J:Lf0/d0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lf0/V;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lf0/V;->J:Lf0/d0;

    invoke-interface {v0}, Lf0/d0;->onCancel()V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    iget-object v0, p0, Lf0/V;->J:Lf0/d0;

    invoke-interface {v0}, Lf0/d0;->a()V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
