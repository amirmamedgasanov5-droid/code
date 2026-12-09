.class public final Lq/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final I:LB/k;

.field public J:Z

.field public final synthetic K:Lq/s;


# direct methods
.method public constructor <init>(Lq/s;LB/k;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq/r;->K:Lq/s;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lq/r;->J:Z

    iput-object p2, p0, Lq/r;->I:LB/k;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    new-instance v0, LG1/a;

    const/16 v1, 0x16

    invoke-direct {v0, v1, p0}, LG1/a;-><init>(ILjava/lang/Object;)V

    iget-object v1, p0, Lq/r;->I:LB/k;

    invoke-virtual {v1, v0}, LB/k;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
