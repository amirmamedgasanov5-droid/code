.class public abstract LB4/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LB4/g;


# instance fields
.field public final I:LB4/h;


# direct methods
.method public constructor <init>(LB4/h;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LB4/a;->I:LB4/h;

    return-void
.end method


# virtual methods
.method public final getKey()LB4/h;
    .locals 1

    iget-object v0, p0, LB4/a;->I:LB4/h;

    return-object v0
.end method

.method public bridge l(LB4/h;)LB4/i;
    .locals 0

    invoke-static {p0, p1}, LO3/p;->b(LB4/g;LB4/h;)LB4/i;

    move-result-object p1

    return-object p1
.end method

.method public bridge r(LB4/h;)LB4/g;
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

.method public final bridge u(LB4/i;)LB4/i;
    .locals 0

    invoke-static {p0, p1}, LO3/p;->c(LB4/g;LB4/i;)LB4/i;

    move-result-object p1

    return-object p1
.end method
