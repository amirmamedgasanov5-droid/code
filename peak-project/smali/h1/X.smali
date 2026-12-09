.class public final Lh1/X;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# instance fields
.field public final synthetic I:LU4/g;

.field public final synthetic J:LK4/c;


# direct methods
.method public constructor <init>(LU4/g;Lh1/Y;LK4/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh1/X;->I:LU4/g;

    iput-object p3, p0, Lh1/X;->J:LK4/c;

    return-void
.end method


# virtual methods
.method public final doFrame(J)V
    .locals 1

    iget-object v0, p0, Lh1/X;->J:LK4/c;

    :try_start_0
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {p1}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object p1

    :goto_0
    iget-object p2, p0, Lh1/X;->I:LU4/g;

    invoke-virtual {p2, p1}, LU4/g;->y(Ljava/lang/Object;)V

    return-void
.end method
