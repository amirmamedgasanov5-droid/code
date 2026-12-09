.class public final synthetic LU/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Z

.field public final synthetic K:LK4/a;


# direct methods
.method public synthetic constructor <init>(ZLK4/a;I)V
    .locals 0

    iput p3, p0, LU/h;->I:I

    iput-boolean p1, p0, LU/h;->J:Z

    iput-object p2, p0, LU/h;->K:LK4/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    iget v0, p0, LU/h;->I:I

    packed-switch v0, :pswitch_data_0

    iget-boolean v0, p0, LU/h;->J:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, LU/h;->K:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    iget-boolean v0, p0, LU/h;->J:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, LU/h;->K:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_1
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1
    iget-boolean v0, p0, LU/h;->J:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, LU/h;->K:LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_2
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
