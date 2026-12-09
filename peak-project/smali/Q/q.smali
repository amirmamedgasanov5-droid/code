.class public final LQ/q;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LR/s0;


# instance fields
.field public final a:LR/x0;

.field public b:LH0/d;

.field public final c:Lv0/g0;

.field public final d:LO/L;


# direct methods
.method public constructor <init>(LR/x0;LH0/d;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LQ/q;->a:LR/x0;

    iput-object p2, p0, LQ/q;->b:LH0/d;

    new-instance p1, LD1/l;

    const-wide/16 v0, 0x0

    invoke-direct {p1, v0, v1}, LD1/l;-><init>(J)V

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, LQ/q;->c:Lv0/g0;

    sget-object p1, LO/T;->a:[J

    new-instance p1, LO/L;

    invoke-direct {p1}, LO/L;-><init>()V

    iput-object p1, p0, LQ/q;->d:LO/L;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LQ/q;->a:LR/x0;

    invoke-virtual {v0}, LR/x0;->f()LR/s0;

    move-result-object v0

    invoke-interface {v0}, LR/s0;->a()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final b()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LQ/q;->a:LR/x0;

    invoke-virtual {v0}, LR/x0;->f()LR/s0;

    move-result-object v0

    invoke-interface {v0}, LR/s0;->b()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
