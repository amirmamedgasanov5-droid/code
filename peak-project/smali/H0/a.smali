.class public abstract LH0/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LH0/e;

.field public static final b:LH0/e;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LH0/e;

    const/high16 v1, -0x40800000    # -1.0f

    invoke-direct {v0, v1}, LH0/e;-><init>(F)V

    sput-object v0, LH0/a;->a:LH0/e;

    new-instance v0, LH0/e;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {v0, v1}, LH0/e;-><init>(F)V

    sput-object v0, LH0/a;->b:LH0/e;

    return-void
.end method

.method public static final a(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static final b(LH0/q;LK4/f;)LH0/q;
    .locals 1

    new-instance v0, LH0/k;

    invoke-direct {v0, p1}, LH0/k;-><init>(LK4/f;)V

    invoke-interface {p0, v0}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static final c(LH0/q;Lv0/r;)LH0/q;
    .locals 3

    sget-object v0, LH0/l;->I:LH0/l;

    invoke-interface {p0, v0}, LH0/q;->a(LK4/c;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    const v0, 0x48ae8da7

    invoke-virtual {p1, v0}, Lv0/r;->a0(I)V

    sget-object v0, LH0/n;->a:LH0/n;

    new-instance v1, LH0/m;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p1}, LH0/m;-><init>(ILjava/lang/Object;)V

    invoke-interface {p0, v1, v0}, LH0/q;->b(LK4/e;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, LH0/q;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lv0/r;->p(Z)V

    return-object p0
.end method

.method public static final d(LH0/q;Lv0/r;)LH0/q;
    .locals 1

    const v0, 0x1a365f2c

    invoke-virtual {p1, v0}, Lv0/r;->Z(I)V

    invoke-static {p0, p1}, LH0/a;->c(LH0/q;Lv0/r;)LH0/q;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lv0/r;->p(Z)V

    return-object p0
.end method
