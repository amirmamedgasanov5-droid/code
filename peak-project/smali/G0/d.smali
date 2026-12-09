.class public final LG0/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lw0/K;
.implements LB4/g;


# static fields
.field public static final J:Lj4/a;


# instance fields
.field public final I:Lv0/r;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lj4/a;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lj4/a;-><init>(I)V

    sput-object v0, LG0/d;->J:Lj4/a;

    return-void
.end method

.method public constructor <init>(Lv0/r;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LG0/d;->I:Lv0/r;

    return-void
.end method


# virtual methods
.method public final getKey()LB4/h;
    .locals 1

    sget-object v0, LG0/d;->J:Lj4/a;

    return-object v0
.end method

.method public final l(LB4/h;)LB4/i;
    .locals 0

    invoke-static {p0, p1}, LO3/p;->b(LB4/g;LB4/h;)LB4/i;

    move-result-object p1

    return-object p1
.end method

.method public final o(Ljava/lang/Integer;)Ljava/util/List;
    .locals 0

    iget-object p1, p0, LG0/d;->I:Lv0/r;

    invoke-virtual {p1}, Lv0/r;->H()Ljava/util/List;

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
