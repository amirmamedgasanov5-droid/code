.class public final LR/r0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LR/E0;

.field public final b:Lv0/g0;

.field public final synthetic c:LR/x0;


# direct methods
.method public constructor <init>(LR/x0;LR/E0;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR/r0;->c:LR/x0;

    iput-object p2, p0, LR/r0;->a:LR/E0;

    const/4 p1, 0x0

    invoke-static {p1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p1

    iput-object p1, p0, LR/r0;->b:Lv0/g0;

    return-void
.end method


# virtual methods
.method public final a(LK4/c;LK4/c;)LR/q0;
    .locals 8

    iget-object v0, p0, LR/r0;->b:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LR/q0;

    iget-object v2, p0, LR/r0;->c:LR/x0;

    if-nez v1, :cond_0

    new-instance v1, LR/q0;

    new-instance v3, LR/u0;

    iget-object v4, v2, LR/x0;->a:LG0/a;

    invoke-virtual {v4}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {p2, v4}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iget-object v5, v2, LR/x0;->a:LG0/a;

    invoke-virtual {v5}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {p2, v5}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iget-object v6, p0, LR/r0;->a:LR/E0;

    iget-object v7, v6, LR/E0;->a:LK4/c;

    invoke-interface {v7, v5}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LR/r;

    invoke-virtual {v5}, LR/r;->d()V

    invoke-direct {v3, v2, v4, v5, v6}, LR/u0;-><init>(LR/x0;Ljava/lang/Object;LR/r;LR/E0;)V

    invoke-direct {v1, p0, v3, p1, p2}, LR/q0;-><init>(LR/r0;LR/u0;LK4/c;LK4/c;)V

    invoke-virtual {v0, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v0, v2, LR/x0;->i:LF0/v;

    invoke-virtual {v0, v3}, LF0/v;->add(Ljava/lang/Object;)Z

    :cond_0
    check-cast p2, Lkotlin/jvm/internal/l;

    iput-object p2, v1, LR/q0;->K:Lkotlin/jvm/internal/l;

    check-cast p1, Lkotlin/jvm/internal/l;

    iput-object p1, v1, LR/q0;->J:Lkotlin/jvm/internal/l;

    invoke-virtual {v2}, LR/x0;->f()LR/s0;

    move-result-object p1

    invoke-virtual {v1, p1}, LR/q0;->b(LR/s0;)V

    return-object v1
.end method
