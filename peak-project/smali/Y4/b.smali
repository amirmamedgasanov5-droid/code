.class public abstract LY4/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:[LB4/d;

.field public static final b:LZ4/u;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 3

    const/4 v0, 0x0

    new-array v0, v0, [LB4/d;

    sput-object v0, LY4/b;->a:[LB4/d;

    new-instance v0, LZ4/u;

    const-string v1, "NULL"

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LY4/b;->b:LZ4/u;

    return-void
.end method

.method public static final a(LB4/i;Ljava/lang/Object;Ljava/lang/Object;LK4/e;LB4/d;)Ljava/lang/Object;
    .locals 2

    invoke-static {p0, p2}, LZ4/a;->m(LB4/i;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    :try_start_0
    new-instance v0, LY4/w;

    invoke-direct {v0, p4, p0}, LY4/w;-><init>(LB4/d;LB4/i;)V

    instance-of v1, p3, LD4/a;

    if-nez v1, :cond_0

    invoke-static {p3, p1, v0}, LO3/v;->c(LK4/e;Ljava/lang/Object;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    const/4 v1, 0x2

    invoke-static {v1, p3}, Lkotlin/jvm/internal/x;->c(ILjava/lang/Object;)V

    invoke-interface {p3, p1, v0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    invoke-static {p0, p2}, LZ4/a;->g(LB4/i;Ljava/lang/Object;)V

    sget-object p0, LC4/a;->I:LC4/a;

    if-ne p1, p0, :cond_1

    const-string p0, "frame"

    invoke-static {p4, p0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_1
    return-object p1

    :goto_1
    invoke-static {p0, p2}, LZ4/a;->g(LB4/i;Ljava/lang/Object;)V

    throw p1
.end method
