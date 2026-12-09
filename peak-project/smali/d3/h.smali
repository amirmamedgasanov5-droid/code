.class public final Ld3/h;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static volatile e:Ld3/d;


# instance fields
.field public final a:Ll3/a;

.field public final b:Ll3/a;

.field public final c:Lh3/b;

.field public final d:Li3/g;


# direct methods
.method public constructor <init>(Ll3/a;Ll3/a;Lh3/b;Li3/g;Li3/h;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld3/h;->a:Ll3/a;

    iput-object p2, p0, Ld3/h;->b:Ll3/a;

    iput-object p3, p0, Ld3/h;->c:Lh3/b;

    iput-object p4, p0, Ld3/h;->d:Li3/g;

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, LB/c;

    const/4 p2, 0x6

    invoke-direct {p1, p2, p5}, LB/c;-><init>(ILjava/lang/Object;)V

    iget-object p2, p5, Li3/h;->a:Ljava/util/concurrent/Executor;

    invoke-interface {p2, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static a()Ld3/h;
    .locals 2

    sget-object v0, Ld3/h;->e:Ld3/d;

    if-eqz v0, :cond_0

    iget-object v0, v0, Ld3/d;->M:Lw4/a;

    invoke-interface {v0}, Lw4/a;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ld3/h;

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Not initialized!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static b(Landroid/content/Context;)V
    .locals 2

    sget-object v0, Ld3/h;->e:Ld3/d;

    if-nez v0, :cond_1

    const-class v0, Ld3/h;

    monitor-enter v0

    :try_start_0
    sget-object v1, Ld3/h;->e:Ld3/d;

    if-nez v1, :cond_0

    new-instance v1, Ld3/c;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p0, v1, Ld3/c;->a:Landroid/content/Context;

    invoke-virtual {v1}, Ld3/c;->b()Ld3/d;

    move-result-object p0

    sput-object p0, Ld3/h;->e:Ld3/d;

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_0
    :goto_0
    monitor-exit v0

    goto :goto_2

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_2
    return-void
.end method


# virtual methods
.method public final c(Lb3/a;)LB/d;
    .locals 7

    new-instance v6, LB/d;

    if-eqz p1, :cond_0

    sget-object v0, Lb3/a;->d:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    :goto_0
    move-object v1, v0

    goto :goto_1

    :cond_0
    new-instance v0, La3/b;

    const-string v1, "proto"

    invoke-direct {v0, v1}, La3/b;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    goto :goto_0

    :goto_1
    sget-object v0, La3/c;->I:La3/c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, ""

    iget-object v3, p1, Lb3/a;->a:Ljava/lang/String;

    iget-object p1, p1, Lb3/a;->b:Ljava/lang/String;

    if-nez p1, :cond_1

    if-nez v3, :cond_1

    const/4 p1, 0x0

    goto :goto_3

    :cond_1
    if-nez p1, :cond_2

    goto :goto_2

    :cond_2
    move-object v2, p1

    :goto_2
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v4, "1$"

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\\"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "UTF-8"

    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    :goto_3
    new-instance v2, Ld3/b;

    const-string v3, "cct"

    invoke-direct {v2, v3, p1, v0}, Ld3/b;-><init>(Ljava/lang/String;[BLa3/c;)V

    const/16 v4, 0xe

    const/4 v5, 0x0

    move-object v0, v6

    move-object v3, p0

    invoke-direct/range {v0 .. v5}, LB/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V

    return-object v6
.end method
