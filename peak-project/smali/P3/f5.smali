.class public abstract LP3/f5;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(Lx4/e;LK4/a;)Lx4/d;
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    if-eqz p0, :cond_2

    sget-object v0, Lx4/m;->a:Lx4/m;

    const/4 v1, 0x1

    if-eq p0, v1, :cond_1

    const/4 v1, 0x2

    if-ne p0, v1, :cond_0

    new-instance p0, Lx4/o;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx4/o;->I:LK4/a;

    iput-object v0, p0, Lx4/o;->J:Ljava/lang/Object;

    goto :goto_0

    :cond_0
    new-instance p0, LD2/c;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    :cond_1
    new-instance p0, Lx4/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx4/j;->I:LK4/a;

    iput-object v0, p0, Lx4/j;->J:Ljava/lang/Object;

    goto :goto_0

    :cond_2
    new-instance p0, Lx4/k;

    invoke-direct {p0, p1}, Lx4/k;-><init>(LK4/a;)V

    :goto_0
    return-object p0
.end method

.method public static b(LK4/a;)Lx4/k;
    .locals 1

    const-string v0, "initializer"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lx4/k;

    invoke-direct {v0, p0}, Lx4/k;-><init>(LK4/a;)V

    return-object v0
.end method
