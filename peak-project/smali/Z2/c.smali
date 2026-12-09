.class public final synthetic LZ2/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LJ2/g;

.field public final synthetic K:Lx2/C;


# direct methods
.method public synthetic constructor <init>(LJ2/g;Lx2/C;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, LZ2/c;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LZ2/c;->J:LJ2/g;

    iput-object p2, p0, LZ2/c;->K:Lx2/C;

    return-void
.end method

.method public synthetic constructor <init>(Lx2/C;LJ2/g;)V
    .locals 1

    .line 2
    const/4 v0, 0x0

    iput v0, p0, LZ2/c;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LZ2/c;->K:Lx2/C;

    iput-object p2, p0, LZ2/c;->J:LJ2/g;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 6

    sget-object v0, Lx4/n;->a:Lx4/n;

    iget-object v1, p0, LZ2/c;->K:Lx2/C;

    iget-object v2, p0, LZ2/c;->J:LJ2/g;

    iget v3, p0, LZ2/c;->I:I

    packed-switch v3, :pswitch_data_0

    invoke-virtual {v2}, LJ2/g;->d()V

    new-instance v2, LY2/d;

    const/16 v3, 0xc

    invoke-direct {v2, v3}, LY2/d;-><init>(I)V

    const-string v3, "auth/register"

    invoke-virtual {v1, v3, v2}, Lx2/C;->k(Ljava/lang/String;LK4/c;)V

    return-object v0

    :pswitch_0
    sget-object v3, LJ2/a;->a:LJ2/a;

    iget-object v3, v1, Lx2/C;->a:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "getApplicationContext(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, LZ2/d;

    const/4 v5, 0x0

    invoke-direct {v4, v2, v5, v1}, LZ2/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, LH/e;

    const/4 v3, 0x5

    invoke-direct {v2, v1, v3, v4}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    sget-object v1, LJ2/a;->b:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
