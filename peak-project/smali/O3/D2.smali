.class public abstract LO3/D2;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(LI1/j;)LI1/l;
    .locals 3

    new-instance v0, LI1/i;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, LI1/m;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, LI1/i;->c:LI1/m;

    new-instance v1, LI1/l;

    invoke-direct {v1, v0}, LI1/l;-><init>(LI1/i;)V

    iput-object v1, v0, LI1/i;->b:LI1/l;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    iput-object v2, v0, LI1/i;->a:Ljava/lang/Object;

    :try_start_0
    invoke-interface {p0, v0}, LI1/j;->b(LI1/i;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    iput-object p0, v0, LI1/i;->a:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    iget-object v0, v1, LI1/l;->J:LI1/k;

    invoke-virtual {v0, p0}, LI1/h;->i(Ljava/lang/Throwable;)Z

    :cond_0
    :goto_0
    return-object v1
.end method
