.class public final Lo4/e;
.super Ll4/a;
.source "SourceFile"

# interfaces
.implements Lm4/e;


# instance fields
.field public final N:Lp4/a;


# direct methods
.method public constructor <init>(Lo4/a;Ljava/util/concurrent/Executor;LP3/V7;Lp4/a;)V
    .locals 6

    invoke-direct {p0, p1, p2}, Ll4/a;-><init>(Lo4/a;Ljava/util/concurrent/Executor;)V

    iput-object p4, p0, Lo4/e;->N:Lp4/a;

    new-instance p1, LP3/j5;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p4}, Lp4/a;->a()Z

    move-result p2

    if-eqz p2, :cond_0

    sget-object p2, LP3/B5;->K:LP3/B5;

    goto :goto_0

    :cond_0
    sget-object p2, LP3/B5;->J:LP3/B5;

    :goto_0
    iput-object p2, p1, LP3/j5;->K:Ljava/lang/Object;

    new-instance p2, LP3/A0;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    new-instance p4, Lh4/c;

    const/16 v0, 0x8

    const/4 v1, 0x0

    invoke-direct {p4, v0, v1}, Lh4/c;-><init>(IZ)V

    sget-object v0, LP3/e7;->J:LP3/e7;

    iput-object v0, p4, Lh4/c;->J:Ljava/lang/Object;

    new-instance v0, LP3/f7;

    invoke-direct {v0, p4}, LP3/f7;-><init>(Lh4/c;)V

    iput-object v0, p2, LP3/A0;->c:Ljava/lang/Object;

    new-instance p4, LP3/d7;

    invoke-direct {p4, p2}, LP3/d7;-><init>(LP3/A0;)V

    iput-object p4, p1, LP3/j5;->L:Ljava/lang/Object;

    new-instance v2, LF0/A;

    const/4 p2, 0x1

    invoke-direct {v2, p1, p2}, LF0/A;-><init>(LP3/j5;I)V

    sget-object v3, LP3/D5;->P:LP3/D5;

    invoke-virtual {p3}, LP3/V7;->c()Ljava/lang/String;

    move-result-object v4

    sget-object p1, Li4/l;->I:Li4/l;

    new-instance p2, LP3/R7;

    const/4 v5, 0x0

    move-object v0, p2

    move-object v1, p3

    invoke-direct/range {v0 .. v5}, LP3/R7;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {p1, p2}, Li4/l;->execute(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public final c()[Lr3/c;
    .locals 1

    iget-object v0, p0, Lo4/e;->N:Lp4/a;

    invoke-virtual {v0}, Lp4/a;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Li4/i;->a:[Lr3/c;

    goto :goto_0

    :cond_0
    sget-object v0, Li4/i;->b:Lr3/c;

    filled-new-array {v0}, [Lr3/c;

    move-result-object v0

    :goto_0
    return-object v0
.end method
