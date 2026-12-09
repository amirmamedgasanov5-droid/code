.class public final LR/q0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/T0;


# instance fields
.field public final I:LR/u0;

.field public J:Lkotlin/jvm/internal/l;

.field public K:Lkotlin/jvm/internal/l;

.field public final synthetic L:LR/r0;


# direct methods
.method public constructor <init>(LR/r0;LR/u0;LK4/c;LK4/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR/q0;->L:LR/r0;

    iput-object p2, p0, LR/q0;->I:LR/u0;

    check-cast p3, Lkotlin/jvm/internal/l;

    iput-object p3, p0, LR/q0;->J:Lkotlin/jvm/internal/l;

    check-cast p4, Lkotlin/jvm/internal/l;

    iput-object p4, p0, LR/q0;->K:Lkotlin/jvm/internal/l;

    return-void
.end method


# virtual methods
.method public final b(LR/s0;)V
    .locals 4

    iget-object v0, p0, LR/q0;->K:Lkotlin/jvm/internal/l;

    invoke-interface {p1}, LR/s0;->b()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, LR/q0;->L:LR/r0;

    iget-object v1, v1, LR/r0;->c:LR/x0;

    invoke-virtual {v1}, LR/x0;->g()Z

    move-result v1

    iget-object v2, p0, LR/q0;->I:LR/u0;

    if-eqz v1, :cond_0

    iget-object v1, p0, LR/q0;->K:Lkotlin/jvm/internal/l;

    invoke-interface {p1}, LR/s0;->a()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iget-object v3, p0, LR/q0;->J:Lkotlin/jvm/internal/l;

    invoke-interface {v3, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LR/z;

    invoke-virtual {v2, v1, v0, p1}, LR/u0;->g(Ljava/lang/Object;Ljava/lang/Object;LR/z;)V

    goto :goto_0

    :cond_0
    iget-object v1, p0, LR/q0;->J:Lkotlin/jvm/internal/l;

    invoke-interface {v1, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LR/z;

    invoke-virtual {v2, v0, p1}, LR/u0;->h(Ljava/lang/Object;LR/z;)V

    :goto_0
    return-void
.end method

.method public final getValue()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LR/q0;->L:LR/r0;

    iget-object v0, v0, LR/r0;->c:LR/x0;

    invoke-virtual {v0}, LR/x0;->f()LR/s0;

    move-result-object v0

    invoke-virtual {p0, v0}, LR/q0;->b(LR/s0;)V

    iget-object v0, p0, LR/q0;->I:LR/u0;

    iget-object v0, v0, LR/u0;->R:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
