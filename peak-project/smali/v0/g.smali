.class public final Lv0/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LB4/g;


# static fields
.field public static final I:Lv0/U;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lv0/U;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lv0/U;-><init>(I)V

    sput-object v0, Lv0/g;->I:Lv0/U;

    return-void
.end method


# virtual methods
.method public final getKey()LB4/h;
    .locals 1

    sget-object v0, Lv0/g;->I:Lv0/U;

    return-object v0
.end method

.method public final l(LB4/h;)LB4/i;
    .locals 0

    invoke-static {p0, p1}, LO3/p;->b(LB4/g;LB4/h;)LB4/i;

    move-result-object p1

    return-object p1
.end method

.method public final r(LB4/h;)LB4/g;
    .locals 0

    invoke-static {p0, p1}, LO3/p;->a(LB4/g;LB4/h;)LB4/g;

    move-result-object p1

    return-object p1
.end method

.method public final s(LK4/e;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-interface {p1, p2, p0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final u(LB4/i;)LB4/i;
    .locals 0

    invoke-static {p0, p1}, LO3/p;->c(LB4/g;LB4/i;)LB4/i;

    move-result-object p1

    return-object p1
.end method
