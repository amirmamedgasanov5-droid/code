.class public abstract LY4/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY4/o;


# instance fields
.field public final I:LB4/i;

.field public final J:I

.field public final K:LW4/a;


# direct methods
.method public constructor <init>(LB4/i;ILW4/a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LY4/f;->I:LB4/i;

    iput p2, p0, LY4/f;->J:I

    iput-object p3, p0, LY4/f;->K:LW4/a;

    return-void
.end method


# virtual methods
.method public final a(LB4/i;ILW4/a;)LX4/e;
    .locals 4

    iget-object v0, p0, LY4/f;->I:LB4/i;

    invoke-interface {p1, v0}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object p1

    sget-object v1, LW4/a;->I:LW4/a;

    iget-object v2, p0, LY4/f;->K:LW4/a;

    iget v3, p0, LY4/f;->J:I

    if-eq p3, v1, :cond_0

    goto :goto_2

    :cond_0
    const/4 p3, -0x3

    if-ne v3, p3, :cond_1

    goto :goto_1

    :cond_1
    if-ne p2, p3, :cond_2

    :goto_0
    move p2, v3

    goto :goto_1

    :cond_2
    const/4 p3, -0x2

    if-ne v3, p3, :cond_3

    goto :goto_1

    :cond_3
    if-ne p2, p3, :cond_4

    goto :goto_0

    :cond_4
    add-int/2addr p2, v3

    if-ltz p2, :cond_5

    goto :goto_1

    :cond_5
    const p2, 0x7fffffff

    :goto_1
    move-object p3, v2

    :goto_2
    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    if-ne p2, v3, :cond_6

    if-ne p3, v2, :cond_6

    return-object p0

    :cond_6
    invoke-virtual {p0, p1, p2, p3}, LY4/f;->e(LB4/i;ILW4/a;)LY4/f;

    move-result-object p1

    return-object p1
.end method

.method public b()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public abstract d(LW4/o;LY4/e;)Ljava/lang/Object;
.end method

.method public abstract e(LB4/i;ILW4/a;)LY4/f;
.end method

.method public f()LX4/e;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public g(LU4/w;)LW4/p;
    .locals 5

    const/4 v0, -0x3

    iget v1, p0, LY4/f;->J:I

    if-ne v1, v0, :cond_0

    const/4 v1, -0x2

    :cond_0
    sget-object v0, LU4/x;->K:LU4/x;

    new-instance v2, LY4/e;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, LY4/e;-><init>(LY4/f;LB4/d;)V

    const/4 v3, 0x4

    iget-object v4, p0, LY4/f;->K:LW4/a;

    invoke-static {v1, v3, v4}, LW4/j;->a(IILW4/a;)LW4/c;

    move-result-object v1

    invoke-interface {p1}, LU4/w;->f()LB4/i;

    move-result-object p1

    const/4 v3, 0x1

    iget-object v4, p0, LY4/f;->I:LB4/i;

    invoke-static {p1, v4, v3}, LU4/y;->h(LB4/i;LB4/i;Z)LB4/i;

    move-result-object p1

    sget-object v3, LU4/F;->a:Lb5/e;

    if-eq p1, v3, :cond_1

    sget-object v4, LB4/e;->I:LB4/e;

    invoke-interface {p1, v4}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v4

    if-nez v4, :cond_1

    invoke-interface {p1, v3}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object p1

    :cond_1
    new-instance v3, LW4/n;

    invoke-direct {v3, p1, v1}, LW4/n;-><init>(LB4/i;LW4/c;)V

    invoke-virtual {v3, v0, v3, v2}, LU4/a;->i0(LU4/x;LU4/a;LK4/e;)V

    return-object v3
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p0}, LY4/f;->b()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    sget-object v1, LB4/j;->I:LB4/j;

    iget-object v2, p0, LY4/f;->I:LB4/i;

    if-eq v2, v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "context="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    const/4 v1, -0x3

    iget v2, p0, LY4/f;->J:I

    if-eq v2, v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "capacity="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    sget-object v1, LW4/a;->I:LW4/a;

    iget-object v2, p0, LY4/f;->K:LW4/a;

    if-eq v2, v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "onBufferOverflow="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x5b

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v1, ", "

    const/4 v2, 0x0

    const/16 v5, 0x3e

    invoke-static/range {v0 .. v5}, Ly4/l;->w(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LK4/c;I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x5d

    invoke-static {v6, v0, v1}, Lk/A;->e(Ljava/lang/StringBuilder;Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
