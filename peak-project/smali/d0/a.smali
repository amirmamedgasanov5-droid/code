.class public final synthetic Ld0/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Z

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LK4/c;Z)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, Ld0/a;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld0/a;->K:Ljava/lang/Object;

    iput-boolean p2, p0, Ld0/a;->J:Z

    return-void
.end method

.method public synthetic constructor <init>(ZLo0/e;)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, Ld0/a;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Ld0/a;->J:Z

    iput-object p2, p0, Ld0/a;->K:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    iget v0, p0, Ld0/a;->I:I

    packed-switch v0, :pswitch_data_0

    sget-object v0, Lx4/n;->a:Lx4/n;

    iget-boolean v1, p0, Ld0/a;->J:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Ld0/a;->K:Ljava/lang/Object;

    check-cast v1, Lo0/e;

    invoke-virtual {v1}, Lo0/e;->i()LX4/y;

    move-result-object v1

    if-eqz v1, :cond_0

    check-cast v1, LX4/E;

    invoke-virtual {v1, v0}, LX4/E;->q(Ljava/lang/Object;)Z

    :cond_0
    return-object v0

    :pswitch_0
    iget-boolean v0, p0, Ld0/a;->J:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-object v1, p0, Ld0/a;->K:Ljava/lang/Object;

    check-cast v1, LK4/c;

    invoke-interface {v1, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
