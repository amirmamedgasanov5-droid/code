.class public final synthetic Lx/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:Lx/p;

.field public final synthetic J:Ljava/util/concurrent/Executor;

.field public final synthetic K:J

.field public final synthetic L:LI1/i;


# direct methods
.method public synthetic constructor <init>(Lx/p;Ljava/util/concurrent/Executor;JLI1/i;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx/o;->I:Lx/p;

    iput-object p2, p0, Lx/o;->J:Ljava/util/concurrent/Executor;

    iput-wide p3, p0, Lx/o;->K:J

    iput-object p5, p0, Lx/o;->L:LI1/i;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 10

    iget-object v1, p0, Lx/o;->I:Lx/p;

    iget-object v2, v1, Lx/p;->i:Landroid/content/Context;

    iget-object v4, p0, Lx/o;->L:LI1/i;

    new-instance v8, Lr/i;

    iget-object v9, p0, Lx/o;->J:Ljava/util/concurrent/Executor;

    iget-wide v5, p0, Lx/o;->K:J

    const/4 v7, 0x1

    move-object v0, v8

    move-object v3, v9

    invoke-direct/range {v0 .. v7}, Lr/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;JI)V

    invoke-interface {v9, v8}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
