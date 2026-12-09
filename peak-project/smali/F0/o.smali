.class public final synthetic LF0/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LK4/c;

.field public final synthetic K:LK4/c;


# direct methods
.method public synthetic constructor <init>(LK4/c;LK4/c;I)V
    .locals 0

    iput p3, p0, LF0/o;->I:I

    iput-object p1, p0, LF0/o;->J:LK4/c;

    iput-object p2, p0, LF0/o;->K:LK4/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, LF0/o;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LF0/o;->J:LK4/c;

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, LF0/o;->K:LK4/c;

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    :pswitch_0
    iget-object v0, p0, LF0/o;->J:LK4/c;

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, LF0/o;->K:LK4/c;

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
