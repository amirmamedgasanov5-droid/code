.class public final LU4/X;
.super LU4/a0;
.source "SourceFile"


# static fields
.field public static final synthetic N:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;


# instance fields
.field public final M:LU4/W;

.field private volatile synthetic _invoked$volatile:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-class v0, LU4/X;

    const-string v1, "_invoked$volatile"

    invoke-static {v0, v1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    move-result-object v0

    sput-object v0, LU4/X;->N:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    return-void
.end method

.method public constructor <init>(LU4/W;)V
    .locals 0

    invoke-direct {p0}, LZ4/j;-><init>()V

    iput-object p1, p0, LU4/X;->M:LU4/W;

    return-void
.end method


# virtual methods
.method public final c(Ljava/lang/Throwable;)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    sget-object v2, LU4/X;->N:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v2, p0, v0, v1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, LU4/X;->M:LU4/W;

    invoke-interface {v0, p1}, LU4/W;->c(Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method
