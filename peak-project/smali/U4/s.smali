.class public abstract LU4/s;
.super LB4/a;
.source "SourceFile"

# interfaces
.implements LB4/f;


# static fields
.field public static final J:LU4/r;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, LU4/r;

    sget-object v1, LB4/e;->I:LB4/e;

    sget-object v2, LU4/q;->I:LU4/q;

    invoke-direct {v0, v1, v2}, LU4/r;-><init>(LB4/h;LK4/c;)V

    sput-object v0, LU4/s;->J:LU4/r;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    sget-object v0, LB4/e;->I:LB4/e;

    invoke-direct {p0, v0}, LB4/a;-><init>(LB4/h;)V

    return-void
.end method


# virtual methods
.method public A()Z
    .locals 1

    instance-of v0, p0, LU4/w0;

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final l(LB4/h;)LB4/i;
    .locals 3

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, LU4/r;

    sget-object v1, LB4/j;->I:LB4/j;

    if-eqz v0, :cond_2

    check-cast p1, LU4/r;

    iget-object v0, p0, LB4/a;->I:LB4/h;

    if-eq v0, p1, :cond_0

    iget-object v2, p1, LU4/r;->J:LB4/h;

    if-ne v2, v0, :cond_1

    :cond_0
    iget-object p1, p1, LU4/r;->I:Lkotlin/jvm/internal/l;

    invoke-interface {p1, p0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LB4/g;

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, p0

    goto :goto_0

    :cond_2
    sget-object v0, LB4/e;->I:LB4/e;

    if-ne v0, p1, :cond_1

    :goto_0
    return-object v1
.end method

.method public final r(LB4/h;)LB4/g;
    .locals 3

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, LU4/r;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    check-cast p1, LU4/r;

    iget-object v0, p0, LB4/a;->I:LB4/h;

    if-eq v0, p1, :cond_0

    iget-object v2, p1, LU4/r;->J:LB4/h;

    if-ne v2, v0, :cond_2

    :cond_0
    iget-object p1, p1, LU4/r;->I:Lkotlin/jvm/internal/l;

    invoke-interface {p1, p0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LB4/g;

    if-eqz p1, :cond_2

    move-object v1, p1

    goto :goto_0

    :cond_1
    sget-object v0, LB4/e;->I:LB4/e;

    if-ne v0, p1, :cond_2

    move-object v1, p0

    :cond_2
    :goto_0
    return-object v1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x40

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {p0}, LU4/y;->j(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public abstract y(LB4/i;Ljava/lang/Runnable;)V
.end method

.method public z(LB4/i;Ljava/lang/Runnable;)V
    .locals 0

    invoke-virtual {p0, p1, p2}, LU4/s;->y(LB4/i;Ljava/lang/Runnable;)V

    return-void
.end method
