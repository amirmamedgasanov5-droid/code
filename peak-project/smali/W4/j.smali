.class public abstract LW4/j;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LW4/i;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, LW4/i;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LW4/j;->a:LW4/i;

    return-void
.end method

.method public static a(IILW4/a;)LW4/c;
    .locals 4

    and-int/lit8 v0, p1, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move p0, v1

    :cond_0
    and-int/lit8 p1, p1, 0x2

    sget-object v0, LW4/a;->I:LW4/a;

    if-eqz p1, :cond_1

    move-object p2, v0

    :cond_1
    const/4 p1, -0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq p0, p1, :cond_8

    const/4 p1, -0x1

    if-eq p0, p1, :cond_6

    if-eqz p0, :cond_4

    const p1, 0x7fffffff

    if-eq p0, p1, :cond_3

    if-ne p2, v0, :cond_2

    new-instance p1, LW4/c;

    invoke-direct {p1, p0, v2}, LW4/c;-><init>(ILK4/c;)V

    goto :goto_1

    :cond_2
    new-instance p1, LW4/m;

    invoke-direct {p1, p0, p2, v2}, LW4/m;-><init>(ILW4/a;LK4/c;)V

    goto :goto_1

    :cond_3
    new-instance p0, LW4/c;

    invoke-direct {p0, p1, v2}, LW4/c;-><init>(ILK4/c;)V

    :goto_0
    move-object p1, p0

    goto :goto_1

    :cond_4
    if-ne p2, v0, :cond_5

    new-instance p0, LW4/c;

    invoke-direct {p0, v1, v2}, LW4/c;-><init>(ILK4/c;)V

    goto :goto_0

    :cond_5
    new-instance p0, LW4/m;

    invoke-direct {p0, v3, p2, v2}, LW4/m;-><init>(ILW4/a;LK4/c;)V

    goto :goto_0

    :cond_6
    if-ne p2, v0, :cond_7

    new-instance p1, LW4/m;

    sget-object p0, LW4/a;->J:LW4/a;

    invoke-direct {p1, v3, p0, v2}, LW4/m;-><init>(ILW4/a;LK4/c;)V

    goto :goto_1

    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "CONFLATED capacity cannot be used with non-default onBufferOverflow"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_8
    if-ne p2, v0, :cond_9

    new-instance p0, LW4/c;

    sget-object p1, LW4/g;->e:LW4/f;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget p1, LW4/f;->b:I

    invoke-direct {p0, p1, v2}, LW4/c;-><init>(ILK4/c;)V

    goto :goto_0

    :cond_9
    new-instance p0, LW4/m;

    invoke-direct {p0, v3, p2, v2}, LW4/m;-><init>(ILW4/a;LK4/c;)V

    goto :goto_0

    :goto_1
    return-object p1
.end method
