.class public final Lv0/A0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LU4/w;
.implements Lv0/x0;


# static fields
.field public static final L:Lv0/g;


# instance fields
.field public final I:LB4/i;

.field public final J:Lv0/A0;

.field public volatile K:LB4/i;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lv0/g;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lv0/A0;->L:Lv0/g;

    return-void
.end method

.method public constructor <init>(LB4/i;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv0/A0;->I:LB4/i;

    iput-object p0, p0, Lv0/A0;->J:Lv0/A0;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 0

    invoke-virtual {p0}, Lv0/A0;->c()V

    return-void
.end method

.method public final b()V
    .locals 0

    return-void
.end method

.method public final c()V
    .locals 4

    iget-object v0, p0, Lv0/A0;->J:Lv0/A0;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lv0/A0;->K:LB4/i;

    if-nez v1, :cond_0

    sget-object v1, Lv0/A0;->L:Lv0/g;

    iput-object v1, p0, Lv0/A0;->K:LB4/i;

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :cond_0
    new-instance v2, Lv0/J;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lv0/J;-><init>(I)V

    sget-object v3, LU4/t;->J:LU4/t;

    invoke-interface {v1, v3}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v1

    check-cast v1, LU4/Y;

    if-eqz v1, :cond_1

    invoke-interface {v1, v2}, LU4/Y;->c(Ljava/util/concurrent/CancellationException;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    :goto_0
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0

    throw v1
.end method

.method public final e()V
    .locals 0

    invoke-virtual {p0}, Lv0/A0;->c()V

    return-void
.end method

.method public final f()LB4/i;
    .locals 6

    iget-object v0, p0, Lv0/A0;->K:LB4/i;

    if-eqz v0, :cond_0

    sget-object v1, Lv0/A0;->L:Lv0/g;

    if-ne v0, v1, :cond_4

    :cond_0
    iget-object v0, p0, Lv0/A0;->I:LB4/i;

    sget-object v1, LG0/d;->J:Lj4/a;

    invoke-interface {v0, v1}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v0

    check-cast v0, LG0/d;

    if-eqz v0, :cond_1

    new-instance v1, Lv0/z0;

    invoke-direct {v1, v0, p0}, Lv0/z0;-><init>(LG0/d;Lv0/A0;)V

    goto :goto_0

    :cond_1
    sget-object v1, LB4/j;->I:LB4/j;

    :goto_0
    iget-object v0, p0, Lv0/A0;->J:Lv0/A0;

    monitor-enter v0

    :try_start_0
    iget-object v2, p0, Lv0/A0;->K:LB4/i;

    if-nez v2, :cond_2

    iget-object v2, p0, Lv0/A0;->I:LB4/i;

    sget-object v3, LU4/t;->J:LU4/t;

    invoke-interface {v2, v3}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v3

    check-cast v3, LU4/Y;

    new-instance v4, LU4/b0;

    invoke-direct {v4, v3}, LU4/b0;-><init>(LU4/Y;)V

    invoke-interface {v2, v4}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object v2

    sget-object v3, LB4/j;->I:LB4/j;

    invoke-interface {v2, v3}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object v2

    invoke-interface {v2, v1}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object v1

    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_2

    :cond_2
    sget-object v3, Lv0/A0;->L:Lv0/g;

    if-ne v2, v3, :cond_3

    iget-object v2, p0, Lv0/A0;->I:LB4/i;

    sget-object v3, LU4/t;->J:LU4/t;

    invoke-interface {v2, v3}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v3

    check-cast v3, LU4/Y;

    new-instance v4, LU4/b0;

    invoke-direct {v4, v3}, LU4/b0;-><init>(LU4/Y;)V

    new-instance v3, Lv0/J;

    const/4 v5, 0x0

    invoke-direct {v3, v5}, Lv0/J;-><init>(I)V

    invoke-virtual {v4, v3}, LU4/h0;->A(Ljava/lang/Object;)Z

    invoke-interface {v2, v4}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object v2

    sget-object v3, LB4/j;->I:LB4/j;

    invoke-interface {v2, v3}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object v2

    invoke-interface {v2, v1}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object v1

    goto :goto_1

    :cond_3
    move-object v1, v2

    :goto_1
    iput-object v1, p0, Lv0/A0;->K:LB4/i;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    move-object v0, v1

    :cond_4
    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    return-object v0

    :goto_2
    monitor-exit v0

    throw v1
.end method
