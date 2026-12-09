.class public final Lv0/z0;
.super LB4/a;
.source "SourceFile"

# interfaces
.implements LU4/u;


# instance fields
.field public final synthetic J:LG0/d;

.field public final synthetic K:Lv0/A0;


# direct methods
.method public constructor <init>(LG0/d;Lv0/A0;)V
    .locals 1

    sget-object v0, LU4/t;->I:LU4/t;

    iput-object p1, p0, Lv0/z0;->J:LG0/d;

    iput-object p2, p0, Lv0/z0;->K:Lv0/A0;

    invoke-direct {p0, v0}, LB4/a;-><init>(LB4/h;)V

    return-void
.end method


# virtual methods
.method public final t(LB4/i;Ljava/lang/Throwable;)V
    .locals 4

    iget-object v0, p0, Lv0/z0;->J:LG0/d;

    new-instance v1, LG0/c;

    iget-object v2, p0, Lv0/z0;->K:Lv0/A0;

    const/4 v3, 0x0

    invoke-direct {v1, v0, v3, v2}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {p2, v1}, LO3/K;->a(Ljava/lang/Throwable;LK4/a;)Z

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, LU4/t;->I:LU4/t;

    iget-object v1, v2, Lv0/A0;->I:LB4/i;

    invoke-interface {v1, v0}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v0

    check-cast v0, LU4/u;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1, p2}, LU4/u;->t(LB4/i;Ljava/lang/Throwable;)V

    return-void

    :cond_0
    throw p2
.end method
