.class public abstract LD4/h;
.super LD4/a;
.source "SourceFile"


# direct methods
.method public constructor <init>(LB4/d;)V
    .locals 1

    invoke-direct {p0, p1}, LD4/a;-><init>(LB4/d;)V

    if-eqz p1, :cond_1

    invoke-interface {p1}, LB4/d;->q()LB4/i;

    move-result-object p1

    sget-object v0, LB4/j;->I:LB4/j;

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Coroutines with restricted suspension must have EmptyCoroutineContext"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public final q()LB4/i;
    .locals 1

    sget-object v0, LB4/j;->I:LB4/j;

    return-object v0
.end method
