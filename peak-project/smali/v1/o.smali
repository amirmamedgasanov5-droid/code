.class public final Lv1/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv1/m;


# instance fields
.field public final a:LC3/b;

.field public final b:Lv1/D;

.field public final c:Lk/t;

.field public final d:Lv1/t;

.field public final e:Lq/p;

.field public final f:Lf0/a;


# direct methods
.method public constructor <init>(LC3/b;Lv1/c;)V
    .locals 4

    sget-object v0, Lv1/p;->a:Lk/t;

    new-instance v1, Lv1/t;

    sget-object v2, Lv1/p;->b:LB/d;

    invoke-direct {v1, v2}, Lv1/t;-><init>(LB/d;)V

    new-instance v2, Lq/p;

    const/16 v3, 0x9

    invoke-direct {v2, v3}, Lq/p;-><init>(I)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv1/o;->a:LC3/b;

    iput-object p2, p0, Lv1/o;->b:Lv1/D;

    iput-object v0, p0, Lv1/o;->c:Lk/t;

    iput-object v1, p0, Lv1/o;->d:Lv1/t;

    iput-object v2, p0, Lv1/o;->e:Lq/p;

    new-instance p1, Lf0/a;

    const/16 p2, 0xb

    invoke-direct {p1, p2, p0}, Lf0/a;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lv1/o;->f:Lf0/a;

    return-void
.end method


# virtual methods
.method public final a(Lv1/I;)Lv1/L;
    .locals 5

    iget-object v0, p0, Lv1/o;->c:Lk/t;

    new-instance v1, LZ2/d;

    const/16 v2, 0xb

    invoke-direct {v1, p0, v2, p1}, LZ2/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v2, v0, Lk/t;->J:Ljava/lang/Object;

    check-cast v2, Lj4/a;

    monitor-enter v2

    :try_start_0
    iget-object v3, v0, Lk/t;->K:Ljava/lang/Object;

    check-cast v3, LO/u;

    invoke-virtual {v3, p1}, LO/u;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lv1/L;

    if-eqz v3, :cond_1

    invoke-interface {v3}, Lv1/L;->a()Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v4, :cond_0

    monitor-exit v2

    goto :goto_2

    :cond_0
    :try_start_1
    iget-object v3, v0, Lk/t;->K:Ljava/lang/Object;

    check-cast v3, LO/u;

    invoke-virtual {v3, p1}, LO/u;->c(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lv1/L;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_4

    :cond_1
    :goto_0
    monitor-exit v2

    :try_start_2
    new-instance v2, LZ2/d;

    const/16 v3, 0xc

    invoke-direct {v2, v0, v3, p1}, LZ2/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v1, v2}, LZ2/d;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lv1/L;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    iget-object v1, v0, Lk/t;->J:Ljava/lang/Object;

    check-cast v1, Lj4/a;

    monitor-enter v1

    :try_start_3
    iget-object v2, v0, Lk/t;->K:Ljava/lang/Object;

    check-cast v2, LO/u;

    invoke-virtual {v2, p1}, LO/u;->a(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_2

    invoke-interface {v3}, Lv1/L;->a()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v0, v0, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, LO/u;

    invoke-virtual {v0, p1, v3}, LO/u;->b(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    goto :goto_3

    :cond_2
    :goto_1
    monitor-exit v1

    :goto_2
    return-object v3

    :goto_3
    monitor-exit v1

    throw p1

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Could not load font"

    invoke-direct {v0, v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :goto_4
    monitor-exit v2

    throw p1
.end method

.method public final b(Lv1/n;Lv1/y;II)Lv1/L;
    .locals 7

    new-instance v6, Lv1/I;

    iget-object v0, p0, Lv1/o;->b:Lv1/D;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0, p2}, Lv1/D;->a(Lv1/y;)Lv1/y;

    move-result-object v2

    iget-object p2, p0, Lv1/o;->a:LC3/b;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, p1

    move v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lv1/I;-><init>(Lv1/n;Lv1/y;IILjava/lang/Object;)V

    invoke-virtual {p0, v6}, Lv1/o;->a(Lv1/I;)Lv1/L;

    move-result-object p1

    return-object p1
.end method
